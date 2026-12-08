Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750115;
	b=mNd0x67DnnpRgTRW7uJiY7GYIVJW18oj1DACF78IKSpE/8xkRmy8JSmzru8ebukJ43c0
	 bMh+jWk8DkDBbrEm3Mfbtj+O/FS9JutDVe9+p7kxIFkK5LPEUo8HVpBXsO4O9hweE97OZ
	 H6/LOf4DXr3L3EEdfoE45q39D+HtVOdQQc6xavH39hjIjmTVmzBPS4azEZ4rqEI99H/QQ
	 8wFKIP5dYsGTjE2wDTm0VbTSAJ64ePS2NgDzdzP2FzwdduoHQf7k5MUze78gaHvZ5Xo+F
	 IdRYEPRkR1uEowNautQmIeWGmMG5BY+/WV7cuk+ATYcTTWK63wOj3RHTi82okNuuYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NfEycvGb3Oj/+3JYIoIBAQcwxzSHzewS+HiPXDQHQyY=;
	b=pk9hvCOo0OZMwT6gg8kc4MerHKksDZtjMIbftJKMxIW0oecYU+vx2CyGkQRzLkgDnObu
	 mwWhItxedGE0Ij2V4V+LvA5Bo+EhJeIc3Y2awSJkeVdcY4lBzhN7TeKZ7PagQqktPEJFx
	 Q/NzbAAeixOaQwDVFcbmczlxhUgw/ULDUi6fX4toSJtf1hRgQ0R82SzkqHPgtWXn09uHv
	 4vy+7Z70bBD/e6jdOgeW+blgDJRR5KOqMD1M+MvXqAzoxDvnO73oTZbcxekeXPlDHnNC5
	 bQU+vedV/ac6fug4QQHPXIxnO5TcyAVoAedjt3NBH/Qycis2uhlITHzQiDEtDhMvg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khnn1Y3n;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDC7606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khnn1Y3n
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-389b2887035so970208eec.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750115; x=1797354915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NfEycvGb3Oj/+3JYIoIBAQcwxzSHzewS+HiPXDQHQyY=;
        b=khnn1Y3n8dD8eVUp6SI9Jotg3nTK6SehvgQaAkLnzbfwfglgYiNfMN0p2lGWgSO6QB
         3BOM3g6VFGS8wOsBiDbFvoVASbDQ2akAKxWkI4WvDq6B8R5fXtxfdkueIX5wM/mDiWox
         D/oYkxkneCYr/SVoqKiiNYjo6pULAzdMf9f9X++AhHofkNUvjoWqoFLTv1FETQT5XWgE
         I3lrjWIbiBD3O+HiGf0C4Gw6eNbBohCbM5zllpv55jvaG9PGgcg04g6IHAJvD7+huWS9
         u74TfnlPhYuM+/upiFyEmAIKGAVQbtGuLw+7ApaFJ2ku/wpM/gL4vikHdxEXZ3x4WTF8
         TzrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750115; x=1797354915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfEycvGb3Oj/+3JYIoIBAQcwxzSHzewS+HiPXDQHQyY=;
        b=h5aiCl33cPuTqj3w6O461N3jAzxEXw5xxqksgJktuG6LiFFdNPeoXaMmhRyfP4/NwH
         LazihxkdAok1IBNXd7fbL10+5H5TyrdrYcYjk8fvjkffwmjCXPYampTPRCIeyj3kAIs6
         NWZqFTFuSxyiX95Vb879dNFsSq34+EnkjdhSYog0vqzhdVXpAVo3S6D0RdfgpH6JcKvM
         KaSaymU3H/lYo7FShijHiNLKvYcVzIHdcH2vgVWl1VnZ8kpXfzbyQ8KPD+pBlD9QqwXs
         WQ7+/yVBavwXfSbZa5Th055ADIcn35dOG5ovJTPa3+5Fx6oqnxl7RFXwggkhTknNl1S+
         /OqQ==
X-Forwarded-Encrypted: i=1; AL+hErG3zjT7mWmwSEw8UspklUF34hrL6TwZ8bXFO/G4LVDhqyZ/kG+5COhgThesBjhWa55pcDRJtHoiWTGU@vger.kernel.org
X-Gm-Message-State: AB4q+uHdm8BiImDlcA4YChnw1M63tyNaUR/dSZhnT1FtOM/Ikjs7urIH
	SvKw2zC6pQpCYyDpRng8C6sAGD87LLUcXEdU3YFYfKZ3J20OY0j0oYkh
X-Gm-Gg: AZFdTZfXE1QUs++ri+GrWURwVNE6KcdMoTF/rrATqJSJ1hx3oCVgGcodJWQWvO+IijF
	FRbZwZHGZCKr403eujPcwmZ04HSaljju2p6Pu42jiEiXgY45aC3jY5eUN3tTC1ChkJnW09rkjlE
	oVaXnFU6KeaJd+rGv9sBJvB7U0A661Z/fIgz2LCa5I3INIbO02AyEwuLOgni5+Z73hFx4PnySPB
	PeFP47B0/6q/eOMuz5Fwp+tEV0VSAWECq+clWlaWMfHdT1kfokOe4epotHWzb8bRGY1EgbmkKy6
	mJCY+D1sF8rgNFp2sLl8CNNKlrTEFRbLFnMUDvFb2dlAMsj3ewqTAACDFaX/XbOimrqq5j31MDq
	Ce0YfbvVgCiTpU/N2JStHyT7SoFfiRNR7V6ZmZLEafepQowSJJsQc5MStTymxVvoTF5v3eZ0D0y
	Tx8DaAiA/cBGlj/DDldcqIRpmYpoUw6zk7hxuM6RT+QNoqoS8ycuury5rVrxfA/sB3+iNbn9w+C
	SjIlx/L4qdCtJOgdBQ4YPw4KYFFYzNe6xpI8CNniab809FJ8qJpsNcsEbwHVBiX0cxhpDhtNQme
	q13f2mqF1uYL3rus+hTEHWbs7xTMbVqldG3DSop3lEKhe5wLogPJEkHEg/0s5k1roUrTzq9rt/0
	=
X-Received: by 2002:a05:7301:905:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-389bc59de69mr104199eec.23.1796750114281;
        Tue, 08 Dec 2026 09:15:14 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm55130351eec.26.2026.12.08.09.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:15:13 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Fabio Estevam <festevam@nabladev.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] ARM: dts: rockchip: rv1103b: Add the virtual and hypervisor timer interrupts
Date: Tue,  8 Dec 2026 17:15:10 +0000
Message-ID: <20261208171510.1282508-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The arch timer node lists only the secure and non-secure physical timer
interrupts. Without the virtual one, a 32-bit kernel that isn't in hyp
mode falls back to the secure physical timer, so its clocksource reads
CNTPCT while the vDSO reads CNTVCT. The boot firmware leaves CNTVOFF
nonzero: on an RV1106B EVB2, user space's clock ran 110.46 s ahead of
the kernel's, and came back 110 s off each time ntpd stepped the
kernel's clock.

List all four interrupts, as the binding orders them and the other
Cortex-A7 Rockchip SoCs do. The kernel then takes the virtual timer
("cp15 timer running at 24.00MHz (virt)"), kernel and vDSO read the
same counter, and ntpd's offset on the same board is 2.8 ms.

Fixes: b4dc241c68f5 ("ARM: dts: rockchip: Add support for RV1103B")
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
The same fix for the RV1106 is in the v4 of its dtsi series:
https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

 arch/arm/boot/dts/rockchip/rv1103b.dtsi | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/rockchip/rv1103b.dtsi b/arch/arm/boot/dts/rockchip/rv1103b.dtsi
index 39f78e073..0408f9f65 100644
--- a/arch/arm/boot/dts/rockchip/rv1103b.dtsi
+++ b/arch/arm/boot/dts/rockchip/rv1103b.dtsi
@@ -40,7 +40,9 @@ timer {
 		compatible = "arm,armv7-timer";
 		clock-frequency = <24000000>;
 		interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>,
-			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>;
+			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>,
+			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>,
+			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>;
 	};
 
 	xin24m: oscillator-24m {

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

