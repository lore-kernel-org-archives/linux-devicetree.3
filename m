Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310011;
	b=Djkfxx1HSu1xPls2SVVLG71WpirjXxrfxwffeqsECvIhZwSa/B5j9GJihvsZMnOHrVeS
	 KBsFKG2HasNz8QgA+iYcNtTfZXgp77jdU8xPiU3gkr5slsk67xXcTHR/bCKBmUIShGE/J
	 SSOCpz0hTqNc5Z7qfvdvHmxxJL1KGXQlhfM6EOTaWcuYUDSa8Hsi08ZBasC8RUjkhPLK8
	 9mBXge1BvuPpAH0g6MEbdqsPiTSnNYinNnrv9Q5hN1PM8XS0wJZbPRVc7NEDSNr3if5zo
	 iHL7nuCobcUdzEql/FrGwcq8VL8AF1P2j7L9aJlrera8w9mSDNzKJ5BWL7+4uTE82kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
	b=tCMn8ULT7gzSA6nMkttnbtVNBMNyMk7Zu1NezUhIRPpBGn4OkmDIsqjbyYDF4onbpl26
	 jev9Ke/XlmiHkzBfV901DwHznqBUMm2N/XNNLEKdlrZJsC5PIIicYvLPz55+Dm5AURilN
	 0pIUaxBD0vGu4ofeL4WIBqm/OsKzL+EtWiIVGyShjJBH657OGxDJkTWHPIKmSkRJAIFpF
	 yGzieYrScJTjBhXHQVhGbonU6zmUfWoSjNRAahu5X52rR7M+77lqKn+DBZdOZ+jR7JJdS
	 4mMZBji+Y/8UhDP9HYAGvIGig7Ev+RlLuR1PI+4j7qH7N1DpOZFttHo6ghuMY9wji1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuiyksxq;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561A9606AC73
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561A9606AC73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuiyksxq
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7513616a12.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310011; x=1796914811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
        b=cuiyksxqtsuc961tmrVSY4ir2NuCEkI1D9LMOZ6HskGfx4lfskWKEwGLzXAPnE3Ozh
         KzhnCIMHZQmI1wHbShhDZJG9JS1Ew69JqGK/wMEAF2BoMVKdblBdGdc9oairkKLftyWr
         HEZCCPdn3ThtXwgZZU2WzZVND0y4tKy39Pjv+6sRom7P+QrzanZx8q3cJmmCTT4Km7f3
         W8F9XLOrrDgR6jTY8KdBE086xUB9Qx50j78vBiiE0jQKYz4QzhTUMWzoM+fXM/S/zBRm
         ctmVIGB6xJQ7zUW6Y5CbWhlku2QSe/9JR1jRuur60V7WRu2c1P4J/8gVG/GReh6otmqw
         kuIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310011; x=1796914811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
        b=mGFRsAvAsKhOLQA5xp2oUTKqpm1I+rNaQh+yaKq9lg+YcqG5M6Q4wT20tp1P7hmsnz
         FzUqit3FLT7FfeOU+cmFyEFqosTCUyI28ufdX4K/HGJMCOW7xAi4Y0KHOMZf2moR0uaW
         OHCk8LURXrc8SlOIDKKLWmnu9OAEFZUHM11vg63WWT7izhEvbqgYUgAJHW5oQmphXkDK
         MpePPSEpN87T4+ywOyY2uCLm3Sxsnagl+8pFkUofQ74EE15d6tw1D4CHZgr9DBAtsUrS
         HNS9bdrHx2nUlp3uvZlXqjzrlHGDquGQzxe87l7gMlPxpRR6PnBTkFM8eG/hNZhfgxPA
         FjQQ==
X-Forwarded-Encrypted: i=1; AL+hErH4VZL6ltzgyNcPDoPjrDDw43q1XtJgeH1L7bR09eMA9LlA5uIHPjJfzE2SCLYjB4YT4V5YlVjZMLml@vger.kernel.org
X-Gm-Message-State: APuU4Z+HgbZmx41lk/lkZP66wu/wBBfUnBwMPsX+EZT0jqWi0wmMImp1
	7vrnxApSI5LXBFs+d0fwbXPXX1j5T7USmLdmdke6rDoEGPbhhocICahD
X-Gm-Gg: AZFdTZf1hNyisHlqL0OwcnPzG4W4jBxcM6A+xr5ONYJi5mxoOqZwsyM1Raw09Nc1pwO
	ZbkDa8bcXWsAJ6LYUc7V2SZfEx1ELebzkmUyZDf3tLMtbpNHHoZke4Cah9JThY8XJmQrnz0c4b1
	kXe+0r6hlzJ0rSfuiImZQA75X1iDi7ADhkB4T2fGALe+YYrArh+mUGvzWtMJb6gJlcjyWhaVExY
	4Hm1/9pJVNGr3zHykZKEbxj+Sn+r3VjZUyLOut3MUb9N/sxZZcHu3M5SUxR0jcK5B8Ok22eqUfu
	7OtySKZVPJcIW+zkK/82nRZ8uwOjluERt8l4I5DpLTpcnbRUmUZNL1ALmWG/z8inLmMX97Bp8Bd
	WnOn9V1B5WEciHOOtW03Hh0KI9j5KpvJqGwC0F+WIo2ZrjNcPUzvBKJi72Yttmjx7jIBZkuvkQQ
	4+ydfXhdrwUZL0JuEIK4++4KVFSj0/N5uP76KrkfG3xb2T1P7k03Ihb14m3zBgz2F5XDHIP5E09
	FJioUIEIA1Y0eo8JqSxNpdKLoILuznLUBhE45Zveldw8YVLuwt8x/61KDYq8/5okwBoFdUtBRUQ
	wiVUg0vVleihmMUSTa4qvrdS0tMslWD/RpSqbkWiCDxjs00kejsrpid2xw==
X-Received: by 2002:a17:90b:2c84:b0:3b0:9fbf:894c with SMTP id 98e67ed59e1d1-3b41c8fe256mr41609285a91.17.1796310010379;
        Thu, 03 Dec 2026 07:00:10 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.07.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:10 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM
Date: Thu,  3 Dec 2026 23:59:53 +0900
Message-ID: <20261203145953.1889-3-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261203145953.1889-1-26rote@gmail.com>
References: <20261203145953.1889-1-26rote@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
AMBA bus reads them to match a driver, so the boot stops there and the
watchdog resets the board. Older firmware on the same device allows the
read and returns 0x001f0e04.

The vendor devicetree for this SoC sets arm,primecell-periphid on this
node, so the registers are never read. Use the same value. The upstream
TPDM driver (0x001f0e00, mask 0x00ffff00) does not match it and no
longer binds to this TPDM. A value it matches would let its probe read
TPDM registers, which I could not test on the affected firmware.

Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bfb..ab87d6b7ad295 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4761,6 +4761,7 @@ stm_out: endpoint {
 		tpdm@10003000 {
 			compatible = "qcom,coresight-tpdm", "arm,primecell";
 			reg = <0x0 0x10003000 0x0 0x1000>;
+			arm,primecell-periphid = <0x000f0e00>;
 
 			clocks = <&aoss_qmp>;
 			clock-names = "apb_pclk";
-- 
2.53.0

