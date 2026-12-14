Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242562;
	b=BfgOPDIxWAR0Y94w3uVSelaqDA5P3iFrLYUTvhOj4wP328ivkgBag87Ws+8w2OcBbL3X
	 Ja22X5ECkVaKiZp898+XAUFoqyoS2Rr7JFpmOD6mwP/qbKmxAdb6VqEOWUHpz33ma+Syx
	 u5N8/S1betXKXKOgasgA+zbw/3egPEaZ9CpX3W6ibXs5K2AYd/960D9vzoFvKCOuQwvNf
	 KQlbHgHPnJNT3L6pwB3E3fyfLq6ulg77AXvOf6za2mEvPp9p3CiD4NMi6ME+tFlJ2Z0W4
	 5MstnNCssR2BNlDTQC+s2hfjkaM/XIGrIx+Edt7Um30nKyQJntxwKzCDzG2eX4Bhipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QkGJO+kgqaCulrnXtUJH9iL49QSQWCoACVPD9LkI2pI=;
	b=iboLyIDmJD837r7+hd8MJBfc+rqLKzUlSgULuHtXWDuEwV6vqog87s+BLvBcYb+u+oHG
	 QdIJMyd7ljcerKfAgEaXVx55Okxjb6ACqSYe1TOPCf61WbB6pYq6PFTU8/o5zSu2J8TvG
	 JO452zsdikvcBH289hQ1DEjXWGhqTMk2gE3eWz2MbzqR0XoytxreYhnYintG31cih3arv
	 yjbGnwUVYUUjB1qwkmVdyiNygdYYr78CNo8ivN/5UlJ9fieEtkmh53v2JCdQrQ/UxUguv
	 WW9IzbQVQrwnz4O2foaW57PFPesHMMBPSduy3r5LvARdRC5nmzh0dTmZaL4NHHuxawg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BG9yskXO;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62895606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62895606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BG9yskXO
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b62e916f9dso97518c88.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242561; x=1797847361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QkGJO+kgqaCulrnXtUJH9iL49QSQWCoACVPD9LkI2pI=;
        b=BG9yskXOYNCNwJAcWt/HT9lKvo3egEalz3GbWlYSmXL5HW6o90sy+B97yd1qXWfLaT
         /4X2WCKvjNeKiyc2WNdJEs1zhYGU47SfdHMMB16AL0T3TPhW+EO8uCMgmUBL0VkK3VWd
         OsKf/XC4Vr/e0LUTZSghthoWHn2ZiT78cQve27qZZGAoDRVW4amwj7M7OHqDlSxw4Ndp
         QaGtUMwDkYYEbiTiTquVGke7G8ok3sQrh6/ggopt8AHAMgKS6xsAtU2UYwTbIhMZRAQ0
         Z+yHtgeOgGIxbkVACypSNvU4OEVGFkQ4kPVVHgmIqNIbwTgTewHA78lA0Amo+rgHcB5q
         35Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242561; x=1797847361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QkGJO+kgqaCulrnXtUJH9iL49QSQWCoACVPD9LkI2pI=;
        b=UfyU4mHL7gZmahysYg5SfbAnZBgLy4P6eZ4pMS1lXb+6aj5a5mEz6hoBUgGjMn8NHN
         uwJq3dP1VHMYwMEQFg9cbi+X2oBJOw0ytaJAoluWmpiYoDPyravYE//Cy4emHiWfMwKX
         pRhaFlbuzJn0RcnV4bLuI0XzLK0+GyWYPNo93IqKeJ8LhbOyOdY1S8fg3C1CylDDFcNf
         +zkafZcPCwwg2eUAx/xFzohF9lX6XgRagxb/SPnx2qnyBfJ/pnAkpv/6ectBXhhh0ILg
         kiZpoZPbLYLaJgqIy3evWp5ZsXHtCK/DOS/Y0BvLILxC3FZcBO54SqL7YBUDe98xGiGB
         z2pw==
X-Forwarded-Encrypted: i=1; AL+hErGHr0CTEz/IPAX4Rh5US4xnCn+k8jl/iM7gjFUkMtbe+NjNc7IFlovJLC/B3RK9xQ5V7ZeyxmPuK7xh@vger.kernel.org
X-Gm-Message-State: AB4q+uFg4NPuyP1yV7WH368IHjoDVzmjfnzVVCmFu0u8WGcfSyTuI3oa
	SubnBVlYY2me1WsnV4W6hlUpGK8EzxqeMqvPJwybM1kcMN2+zHZ94p7F
X-Gm-Gg: AZFdTZdyYW8tVqJuGI8Y+WVhh2VCtDwE8u14VihW03yVVR44qzDGHkej76KVAPPwrnv
	nO/QefxJ6Wi5HIZVUA6WYgG+Yjhm50kJGICPKsVF5b8rBSy+tZN3CFUQraCqDyNh0/hv6p+BadG
	uXPLp/bZS1xLsseGl5/j5HOJo0jiHaYU5vqpwF/1kLy/QgZ6jdsjDxpKd7jGdNFK3Pnd1GSMFZm
	0HPe2JMfiC9/gzZZOiGKshjUVJPfsPokxS1WnSLc5XvthGVU/q8C5Del4IUCK2uyhoeXrnOOqUY
	MlDiDhlKrcakgTwTmL5PHsA96bWJELC/9S2zLrVkgQsUrje49GJEJEfS0ho1QwDUuBsVhgT0ASI
	cpSXQZTC0k+OevmjiU9QEzGbBAPI4NJfVq8C/cgBNx3ZjqjQFshsk+nM9v13uPXKgnJQNrRiy9S
	6DHotWP1Br3lPlxF7iDlTzirY1dEU/tzoNvAmw7qBO2wt42QGFt//wLQq0SU6UaEIPVcLyHACG9
	VhJlDodc0h44JqV/D9tnIJrEaXQAuIE1l57FeqkaGnCMytOGSNlVZMkK80sPXTblV7cZfa1K0N3
	lhQxxJbn8omzN16Ty1CulTHCubNIoT4EIurSh9hqPNiAs9LHLK8rWQapeE7biiaovNEmVlyhL9/
	C6N0B
X-Received: by 2002:a05:7300:bc1a:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-389fc97ad57mr6391481eec.30.1797242561213;
        Mon, 14 Dec 2026 02:02:41 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:02:40 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>
Subject: [PATCH RESEND v3 0/6] arm64: dts: qcom: sm8250-hdk: Enable additional peripherals
Date: Mon, 14 Dec 2026 18:02:19 +0800
Message-ID: <20261214100225.2115624-1-dc_redstone@outlook.com>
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

This series enables additional peripherals on the Qualcomm SM8250 HDK.

It wires up the SDHC2 controller, the LT9611UXC HDMI bridge, the FSA4480
USB-C protocol chip, the PCIe ports, QCA6390 Wi-Fi/BT support, and the
PM8150B LEDs in the SM8250 HDK device tree.

Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
Changes in v3:
- Move the omitted `status` properties to the end of the nodes
- Reordered the root nodes alphabetically which were also omitted in v2.

Link to v2: https://lore.kernel.org/all/20261027080758.3990418-7-dc_redstone@outlook.com/

Changes in v2:
- Add a cover letter to the patch series.
- Reordered nodes alphabetically
- Drop `output-low` and `output-high` properties of the LT9611UXC pinctrl node.
- Move the `status` properties to the end of the nodes.

Link to v1: https://lore.kernel.org/all/20261023072832.2642647-6-dc_redstone@outlook.com/
---

ShiTou Hong (6):
  arm64: dts: qcom: sm8250-hdk: Enable the sdhc_2 port
  arm64: dts: qcom: sm8250-hdk: Add LT9611UXC HDMI bridge
  arm64: dts: qcom: sm8250-hdk: Add FSA4480 USB-C protocol chip
  arm64: dts: qcom: sm8250-hdk: Enable the PCIe ports
  arm64: dts: qcom: sm8250-hdk: Add support of QCA6390
  arm64: dts: qcom: sm8250-hdk: Add PM8150b LEDs

 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 460 +++++++++++++++++++++++-
 1 file changed, 444 insertions(+), 16 deletions(-)

-- 
2.47.3

