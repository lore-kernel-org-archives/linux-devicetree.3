Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788689;
	b=pt2yzjPP6wcvROMr46lTJ4ALP6j79hXD1WleCh+ZTDTcbvi9WkBeLKtmWMM6o8ZpnLPc
	 7Nfmn1Bs7tmlzN3EsLUt+7bpnjGBbqTrBp29FhU8f0nyAcNKRk4KIhKyRc3eYb9F1SqHn
	 qnWuzquG5itKUy2se67jk8S6zI8XthcdJCgspxMasoCq6jvWViedEnNOj8r/0AxE6bCDV
	 1PalKFnme7hQulnpGj41oFGRyYM8JFr4Nsy+fXpJq8qDZMhg31KlmmWWDPqSPHTIpIhjE
	 a6UPCF5YVKD/y5XLa7c9UlwgK/Su4LTFKjndKmhGt9wzJXJG6yLe6sNTQNaH3rCo2Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AzYc1cb7DgYITMxZ0b+m+fXwgzHzwF/gxwohgPrrC6U=;
	b=buposWLDfSnmCrQ9BtjEv2KQ/elvhxpxpIOJhQAGS3zfMrzWJiUY6WSdB588C5FpgKsp
	 ksPg4wpLq7TMjH586gabtawCVwWrChxIrKHXNKwO7TrhodA6XiDbzvUG9jSRrNPHikl0B
	 BmeKJNCfAJCXfqh4H58mVkF3GVUx0heBzYNLWQIjJcpcWgjDxl3RCiotal3KOUCVEedMg
	 JLxDU2suO05wA8ZTnW131JbYh7ueUtl3cq0KyC0IWlg55urOJRdMteqKxXC38WYY3t29E
	 OJJ4HwqKUMAjogMGwnTehKTLDpj3Mf99SZBQFitoVwWIXQmsz8QDmgw9RpNfqWRYriA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="COS8/cXy";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE4F606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 07:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COS8/cXy
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso3599256a12.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788688; x=1799393488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzYc1cb7DgYITMxZ0b+m+fXwgzHzwF/gxwohgPrrC6U=;
        b=COS8/cXyvB3cxawp2oa9j9bH+SWRaBpCX12ckychTYf6Jb/6OZMvvw6J1js2kmJcpN
         ovR+1Vf5VpQaKdRuSdmZj0PBXlKMJ4wpaB5tR1IIsa8T4IXWadBm9KONcTbSYPxyJp1h
         l2IRwpxjuje2pbIIMSLyFSj19xLdcGwBxAHx2IUmWNtFrVEgflDs5wJvT33cGQThweDP
         oBlHhW6GFMZrbJydvln8XH4j1ATuWlkxpg7LUxyXqdu1xE8EnN4joENOJc3T5393mcj0
         XLwKhLpsM49cjQhHTe1b1m4vG/ti7C4QsUJrEpsmoyWCF7siRL/H5tcVaixJ/kN8tH9g
         gAEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788688; x=1799393488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzYc1cb7DgYITMxZ0b+m+fXwgzHzwF/gxwohgPrrC6U=;
        b=0uQrnkD3urB2anr8XKhW7iTziZNO3DlLCbmslpnib7N2a+qjzFnH4ZOA7a6YBs2gu4
         0eBogD+8jOAlHqAgUz+EsQOnCau0P2gGqobvIKIdaPlj9wsqZn7d0OOt6zjZmkX3YgvW
         Z5Z3DnkUlChdZslSo8sjdfyyw301rkuejZs2vd1qaMD7Ljut2FiQDje2JLBguk+PuoVX
         MShKSiCeuJSm04388Hq7/QTFY2D4ZAyrnxVwCBwKt/JYENQLrU4AL2GD57DV/egDMHVF
         p9IU0J/yJtIG87IhNlyAyIo9F6rMqjriOcFHoNtj+I2O4HTq/ESX1y6gPJ9a8KkqDyi5
         RgCw==
X-Forwarded-Encrypted: i=1; AL+hErFjHVjDqKZbqGvSRY+gCfPlBccNmZhVE9Cx+e4TV//4sPqAq47RAFWN/GOzN2aQdfS8XdSiXsf8qcPs@vger.kernel.org
X-Gm-Message-State: AB4q+uHfeHoZ8zvO94M1aieshPqB7HojREX/RtWZ/s219j1ElvwejQDO
	jI7X1wB8UCd/C68J0bP/MTH+eR5Kc0xqYUAVh08Aghu0NlMRsXKgL6N8
X-Gm-Gg: AZFdTZepB2X8bUKUllvx+GPbbz/mNJCCUZlUifGhBkQ7a63zWTIxPRC9UzRivIWUE7q
	8koSPcSRN7BJgWHgheDlp0Pi4MvU7UBVOn9kKOS4dBuGXnQ5AwGqhNGQkuVDa3kXGlUwDV+AB6X
	7QEcw0/3pG9i1XTZZnu7VPfx94uM/DGgtZaHjbFl4aWF3XPBTbylRjqlqDJeIFWEuQtgC5ObfET
	vHz9N8ByDxMk96qspAYGhjNtS3YzgAUwdAPnYAD150J+OBc3d++SWcweiM2F4eaD1uJhD71kdpg
	LY4wUjaSA0vaevWB3ecUUBBahYCzdTFqK03XbFtLyIxmy7pVQZDH0jduOCDRo4KuOLQsgrZpPPv
	o4Smr8EgKVA1ONKo6aGuNv6E/0DHbyYRqLp87l0/gMqBtq7RQF8e/PTp7mlXnX9v0ofo0FDyzhS
	CJfvNQMUrxlM+LRs1HZfcMUql/WpNyzreTmC1oMVlOdptULpDd9s5BZv1JZGPzppLUKEHIPG7d0
	gwdFIeWfRstX3jHYDeupDhoj0RiMX+5ov4XwpuKoa8h76AAMbHN46kPs6+Ua154qrzLyiFlp9ov
	NzAqL/CC0g/DLwzYF9P80dm3VI4kFj8GmcSSJd6XsQ/mgtk7Mxa0sgdr5EPLnW/JOXc0UN8h12V
	FdMCROg==
X-Received: by 2002:a05:6a20:7343:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-430dce390f0mr27448609637.30.1798788688137;
        Thu, 31 Dec 2026 23:31:28 -0800 (PST)
Received: from DESKTOP-IMM9V9V.tail754a39.ts.net ([183.234.199.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm13244522a12.26.2026.12.31.23.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:31:27 -0800 (PST)
From: Yutao Zheng <its.ithaix@gmail.com>
X-Google-Original-From: Yutao Zheng <its.IthaiX@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	John Clark <inindev@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Yutao Zheng <its.IthaiX@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Fix SD supplies on NanoPi M5
Date: Fri,  1 Jan 2027 15:31:14 +0800
Message-ID: <20270101073114.362096-1-its.IthaiX@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The microSD card slot is powered by the GPIO-controlled vcc3v3_sd_s0 rail
(MICROSD1 pin 4, VDD, switched via Q5620 from vcc_3v3_s3), while the
SoC's VCCIO1 domain for SDMMC0 (pin 2A8, VCCIO1_VCC) is supplied by
RK806S-5 PLDO5 (vccio_sd_s0, pin 65), which can switch between 1.8 V
and 3.3 V.

The controller node currently uses the unswitched vcc_3v3_s3 as vmmc
and the fixed 3.3 V card rail as vqmmc. This prevents the MMC core from
switching signalling voltage for UHS-I cards: on a NanoPi M5 with an
SDR104 card, the kernel logs "Skipping voltage switch" and falls back
to high-speed mode at 50 MHz (3.30 V).

Connect vmmc-supply to vcc3v3_sd_s0 and vqmmc-supply to vccio_sd_s0 as
wired in the NanoPi M5 LP4X 2411 schematic (pages 8, 14 and 16). With
this change, the card trains in UHS-I SDR104 mode at 198 MHz (1.80 V).

Fixes: 96cbdfdd3ac2 ("arm64: dts: rockchip: Add FriendlyElec NanoPi M5 support")
Assisted-by: Codex:GPT-6
Signed-off-by: Yutao Zheng <its.IthaiX@gmail.com>
---
Tested on NanoPi M5 via temporary kexec using the same pure-mainline
7.4.0+ Image built from 84298131257d (parent 4282ca8931bb), changing
only these two supply properties in the DTB.

Before (4282ca8931bb DTB):
  dmesg:
    [    6.496954] mmc0: Skipping voltage switch
    [    6.960394] mmc_host mmc0: Bus speed = 50000000Hz (req 50000000Hz, actual 50000000HZ div = 0)
    [    6.960578] mmc0: new high speed SDXC card at address aaaa
  /sys/kernel/debug/mmc0/ios:
    actual clock:   50000000 Hz
    timing spec:    2 (sd high-speed)
    signal voltage: 0 (3.30 V)
  /sys/kernel/debug/regulator/regulator_summary:
    vcc_3v3_s3 -> 2a310000.mmc-vmmc (3300mV)
    vcc3v3_sd_s0 -> 2a310000.mmc-vqmmc (3300mV)
    vccio_sd_s0: 3000mV (0 consumers)

After (84298131257d DTB):
  dmesg:
    [    2.394210] mmc_host mmc0: Bus speed = 198000000Hz (req 200000000Hz, actual 198000000HZ div = 0)
    [    2.434864] dwmmc_rockchip 2a310000.mmc: Successfully tuned phase to 78
    [    2.434874] mmc0: new UHS-I speed SDR104 SDXC card at address aaaa
  /sys/kernel/debug/mmc0/ios:
    actual clock:   198000000 Hz
    timing spec:    6 (sd uhs SDR104)
    signal voltage: 1 (1.80 V)
  /sys/kernel/debug/regulator/regulator_summary:
    vcc3v3_sd_s0 -> 2a310000.mmc-vmmc (3300mV)
    vccio_sd_s0 -> 2a310000.mmc-vqmmc (1800mV)

Three 16 MiB write/fsync/reread SHA256 checks passed on /dev/mmcblk0p9
in both boots (tainted=0). Signal voltages are from kernel debugfs, not
an external meter. W=1 build of rk3576-nanopi-m5.dtb had no warnings.

 arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts b/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts
index c6474b5b955a..9496c9bc19d4 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts
@@ -964,8 +964,8 @@ &sdmmc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sdmmc0_clk>, <&sdmmc0_cmd>, <&sdmmc0_det>, <&sdmmc0_bus4>;
 	sd-uhs-sdr104;
-	vmmc-supply = <&vcc_3v3_s3>;
-	vqmmc-supply = <&vcc3v3_sd_s0>;
+	vmmc-supply = <&vcc3v3_sd_s0>;
+	vqmmc-supply = <&vccio_sd_s0>;
 	status = "okay";
 };
 
-- 
2.53.0

