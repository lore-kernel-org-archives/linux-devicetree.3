Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781275;
	b=EkiiYXV4xrPIxf57xrWJX3ifjJF2j6qa9zxgVDp5SdaGnLY3yE6bc6YmV2zh4d/XsWzx
	 DIMtN8C0Y4EKexc8E4bGCR0W9Qk8Lt3qEx3y1xfXgdI3MMDsSk8av3ernsXlJnznYvHBS
	 jgePeJ/vYyK5kt1+vLlLo8pBGJfzI9IMkGbALW6GaPNdqwA77UtFkB596FDl80KKEGCOh
	 UTICs5KxsmLk7c4Z0SeE5UTpQwE1VUtIslSWjkZSYfn8d16fymTtvDTNCCFZPQ2hq8YD9
	 UrVG1XVdahRumVQICgWjrQPDd8pWFmVg3GrrxNzAj19QEMJUmmQyimdoNMuVMVtKUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
	b=GQP9mBlRKP82UdvV3iezubI06NF88PNQHc4yszUaQ+iV1azh1fVbL6VmuFmU4bj10Jbn
	 V63pBHRIiwxcpCwhHkqraDBihC7ybxAHQIxDB+x+bdQvUHCZK58tY0gk/gV1+J4cO97UC
	 K0Cs13l6y4LwimFnvo3FCy65GXhszfs/cmFuaKHsxtdsx7xfqeGl/qDtU+Af2tU2KKYNE
	 eSkjSK0QvRJe02wmvHYdZt2LG6oFDFT/waoeQgMMlxNkfp2WPZZdqWbQkmXnY7QmQ5F5b
	 z+qY8kA2AkrikBsD9mgdw5+C7nGUXPsbR7Fg97wkTfkVpfrgWGhX+KSuB8WQfM55fPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6RAmmwe;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D613606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D613606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6RAmmwe
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso2559257eec.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781274; x=1798386074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
        b=n6RAmmweybNwdlwgmNy5D004bXWIAzIZHJ649iiDlVNWjU7Qm58lFhDCMiebW6vKrf
         JYFBkwSOnQoE/pq65GhPXhXnUX9iIQ6KU1+TUIx69RKBx59kyDhl0RX9+7GA4TVMGsVn
         oFkiMovIHGOOvhLS2xOB/zyHSaQaIiaObOp65vLK8rnP0gs6T25MaxwEYnhGOsTsE1TK
         UfSi8Ty+SfTV9rmWnAwdCnXH+Xs5noPiuIKpahaYrGjbyVvlhV4V35Sgf8XG8rVMTGbP
         /rZe+zfqtmAQt7AW6A71kWEhLyqma90uYmlm+YmnRiQletjXzgN3un68bljC7bl7CclZ
         35+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781274; x=1798386074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
        b=T3+oBIOE15Ni1deIx2bsbtPo+lbpFj3dI6awcsKg3GlkxgLubJUzP2rMy9x8vHXytp
         idKXdTzap9Nhavk62HysgTvUjM5bKGOrJHumxMEoJDASlLiMmkfTCSrAzkFJLGbaIOpj
         3jvQ5UOj/nC8LhZqWb6b7gtX9zHCkaRr5BsAdjOSP9dljshqN1kAncYy1JcPp7ne1zus
         UnW8BdnYA7G+uVQ276m/AqhOmoBMmH/LIN9aRtIQxTvM+RqUAkcXBvtCW8FBzg6Sq7rG
         GN9qim/WiDJyj9wpwF3cSS4TNfyjjdgTJuFzKNNQRDwkeKOBJ/ut7QDApuCSyVHiwpDF
         RJRA==
X-Forwarded-Encrypted: i=1; AL+hErGOoFjhqINBBmiSkjPygEBwFpeEUu++zUoyRHkJ0l3YJdbVTqKrXvUdOkawi/TMIz5yPPoZWc54PrNR@vger.kernel.org
X-Gm-Message-State: AB4q+uEOeGvAWn75ccgwMEDyTkkJ7F3lLWzpj84eneiUPV3z6zWKzVil
	US3e1W2UzE63JsOA1Mb7NHdAKoB3bDLiUjrITBFp3hE+xQCmEWBokDRw
X-Gm-Gg: AZFdTZdoV8bN58st9QLRVxaPXo+RHu3ii3VZR8wvH4ehobhzOBGzgLOj4TqN55cIevE
	GxuVGIQUg0FpJkptnffUZKwyOUlXzeiLApgLVFG4DF7wjO7Opn76dm+YDlQDed7SMJabm5r9YPl
	7G1WTeVZexqLI2CdS4iSu4JtpFmxHrgNAe57wRsnHQYLpeZTxeswa/h25eiLX23UugSUq4xqxGR
	JzfIcdBELlkbM4W53lw1uLKh9HlVjgQ60ep/eXXviiX0MArBJA9Lm93pXidDZrbYyEvP/t75Xbc
	ZKHn9R2Pj8O55Dv1Unih+z4iflcmymtc9lCZXEis1K6rkESDrZpRVu2V2I5JBtaNclzbIBtpqZx
	1Wm0JfZBk/HfZYN9IaEXUR9tb4uoHgbBzxujs7SR/nH4i9s/5JwhlJYYUdv6WmGbN8ZpU3X5HVm
	aYcGwAc7bL+z+Yy9IakY4JAfb+9F0vuOev4YwDTHVPBcL4W5xPiieyzFyvszYTg2o8+iQfhv8bI
	X7wWPJ291EugLac1CGAQTR+dbUP4ynM+VcFp/P8kAm2j0BxoQyA7pamz6+e94KfhCqn0Dr3xkR1
	3/uPI+ppjhhLR8E+LOnBgXrrlZyzLvbqSKttwDRceBWynuSXf6ml2NEZ1vmmX2YSOc6D6KmEj30
	c9YPe6JAvUOuynmh4iDnN
X-Received: by 2002:a05:7300:6c9f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a9a07c7bbmr8095879eec.4.1797781274115;
        Sun, 20 Dec 2026 07:41:14 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:13 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/4] Add support for the Rockchip RV1106 and RV1103
Date: Sun, 20 Dec 2026 15:40:51 +0000
Message-ID: <20261220154055.2545623-1-weihong.guan@gmail.com>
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

This series adds the devicetree support for the Rockchip RV1106, a
Cortex-A7 SoC aimed at IP cameras, its RV1103 package variant, and the
Luckfox Pico Mini B, a small RV1103 board. It carries on Simon Glass's
series, with his authorship.

Changes in v5, rebased on v7.4-rc7:
- Patch 1: drop Vladislav's Tested-by, which was not given for this
  patch (Krzysztof)
- Patch 2: map 0x200 bytes for the SARADC, as the vendor dtsi does:
  its registers reach 0x127 (Sashiko)
- Patch 4: end the ubi partition at 0x7f00000, 1 MiB before the end
  of the flash. Rockchip's USB loader reaches only the first 261120
  sectors (0x7f80000), so a reflash through it never rewrote the last
  blocks, and UBI refused the stale headers left there (Angelo [2]).
  Through the same loader a Luckfox Pico Plus also reports 261120
  sectors, and reads past them return 0xff (writes not tried)
- Angelo's Tested-by, both given on v4 with v7.4-rc6 and his U-Boot
  RFC: on patch 2 [3] (a Mini B from its SPI NAND with the root on
  UBIFS, and the same board as a Pico Mini A from a microSD card with
  ext4; the Mini B leaves the SARADC disabled), and on patch 4 [2]
  with this partition layout, passed as mtdparts on the kernel
  command line, over several reflashes

Tested here, on v7.4-rc6: patch 2's SARADC node on a Luckfox Pico
Ultra W (RV1106G3; its board dts is not in this series). The driver
probes with the 0x200 mapping, both channels read (channel 0 at 1023
with the board's key released), and adc-keys registers on it. Nothing
else changed in content since v4, whose tests on the Mini B [1] stand.
dt_binding_check (grf, arm/rockchip) and dtbs_check with W=1 are
clean on v7.4-rc7.

I used an AI coding assistant (Claude) for the review follow-up, the
checks and these mails; I reviewed the result. The Ultra W test is
mine, the partition test Angelo's.

Angelo's Pico Mini A binding and dts [4] go on top of this series.

[1] https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com
[2] https://lore.kernel.org/r/20261210130742.2028484-2-angelo.compagnucci@gmail.com
[3] https://lore.kernel.org/r/20261210130742.2028484-1-angelo.compagnucci@gmail.com
[4] https://lore.kernel.org/r/20261210130821.2029783-1-angelo.compagnucci@gmail.com

Simon Glass (4):
  dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
  ARM: dts: rockchip: Add support for RV1106 and RV1103
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
  ARM: dts: rockchip: Add Luckfox Pico Mini B

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/soc/rockchip/grf.yaml |    6 +
 arch/arm/boot/dts/rockchip/Makefile           |    1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   |   89 ++
 arch/arm/boot/dts/rockchip/rv1103.dtsi        |   16 +
 .../arm/boot/dts/rockchip/rv1106-pinctrl.dtsi | 1398 +++++++++++++++++
 arch/arm/boot/dts/rockchip/rv1106.dtsi        |  339 ++++
 7 files changed, 1854 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106-pinctrl.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106.dtsi


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

