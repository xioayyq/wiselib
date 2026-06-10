package com.xioay.util;

import java.time.LocalDate;
import java.time.ZoneOffset;

public class Snowflake {
    private static final long workId = 7; //机器号
    private static final long start = LocalDate.of(2026, 1, 1)
            .atStartOfDay(ZoneOffset.UTC)
            .toInstant().toEpochMilli(); //起始时间
    private static long lastTime = -1L;
    private static long seq = 0;

    public synchronized static long nextId() {
        long now = System.currentTimeMillis();
        if (now < lastTime) {
            //对时钟回拨处理
            try {
                Thread.sleep(1);
                now = System.currentTimeMillis();
            } catch (InterruptedException e) {
                throw new RuntimeException(e);
            }
        }
        if (now == lastTime) {
            seq = (seq + 1);
        } else {
            seq = 0;
            lastTime = now;
        }
        return ((now - start) << 22)
                | (workId << 12)
                | seq;
    }
    /*
    * @Component
@RequiredArgsConstructor
public class Snowflake {
    //使用redis实现随机主键
    private static final StringRedisTemplate s = new StringRedisTemplate();
    private static final long start = LocalDate.of(2026, 1, 1)
                                    .atStartOfDay(ZoneOffset.UTC)
                                    .toInstant().toEpochMilli(); //起始时间

    public static long nextId(String keyName){
        long now = System.currentTimeMillis();
        String ymStr = LocalDate.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
        long seq = s.opsForValue().increment("icr:" + keyName + ":" + ymStr);
        return ((now - start) << 32)
                | seq;
    }
}
    * */
}
