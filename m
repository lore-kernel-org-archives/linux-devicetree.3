Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115200;
	b=nu/+IoTx/juwyVROe7foDYL3CybaXTwPBHfFU0Q3rlJavhBB//wgkQxUDTbJ94d6S8fv
	 30ASlAzvouxbkaBzPyj5oLdgnyBsRUH+oghaUidpMqNutHaba1PxyfEJ6T2WzoDOD8i/R
	 d4Z+PqEco2fpF+kh8gRThpgUxDq/9u2BH58uCrGk6X/xwYGkuMP4suEHVLoBFpp6IMhtA
	 JGJMO+D6HNeRuNWLPZiZ1/6pyZjX8gFTV5j0Y90H7CPXJgfSqrTE2VWqAZtYId1XiHrP+
	 XQBNWuvrjJj5y04TUI6bIOpgCPIvn0olYaEfTC1lvsQ7CtBlZzUf25Ob/740CodKHPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VJNbi1AVCCpcU9Ca8Jf3xriuWZxwdFbaA3jqCvSANCc=;
	b=lDXALyoNMCeytKPe9EkVnlRsgn/EXDxrxGUgScCS4qRSlH5VsG6vELFMqmX36H4vPUZb
	 mTnvlsb5FG3nyfNvp8v1rcMVcVP+Sc/mzKFIzKAWgq74nJpCOU32ZhVxJ4HkZ6WPlxCDr
	 T/jRD4kM3nZygNj7tOReuH5PRL6PHcSnYNr26mh61MvKYaRVvxL5hgEpuk5VP4xUNzWda
	 IisXP9kLssyDp0F3J4tCTPpBsb6BDdfoiKwzimupdvf23TfAup0uLHSLVVWMgNvri1HSD
	 cRPcUWVz+Pt9ntqLL06PrjTQtpAI54F6FMjAMNyOZyHp/0egvNOQCPCfQOW/ixFATLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRq3e7NC;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7443F606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7443F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRq3e7NC
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so853606b3a.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 14:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797115200; x=1797720000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJNbi1AVCCpcU9Ca8Jf3xriuWZxwdFbaA3jqCvSANCc=;
        b=IRq3e7NCMBMmx5scMr/LercJlgYSj+l3ltxOrcprqwYWNbrjXW5v7gZUps5trOzMsV
         WIBJEqchCWd4GXlP7MP3ttrscxS7wVJSXp+nKzjrXZB3/DL9f00NZ31cf7iIuZGJE56y
         Od4CNI2hNyiAxnjrtyPu5H8oc8U/UyFV9AlhGlgJx0EkPgnODxiheqNHOtgG9WMUoS8U
         iYx1ax+VyaL98BUpnwohzh9YqIo7+6dX9sK7B26F085/CWhuarBh9OuDfNjGDxxMTuV2
         m8QL5yJlfi02EZNgl4c3lyXcRf78mQY/QzhSOa9bB5DjGbBOM4ehLwWWte1yRQNk3rsV
         LBFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797115200; x=1797720000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJNbi1AVCCpcU9Ca8Jf3xriuWZxwdFbaA3jqCvSANCc=;
        b=VLrxcpchSWwUkZ002xhrlp0ORXBPKqRxUl3lL1V/Kr4LVodglr45ZdsI8014eUT8oz
         HmGoEFWtML6h0/vlPQ7k4TVaSUexMrcgdLe14TPFi+8Ki3gWBOI7H0LSlBpBhYCw4tGj
         9uciyjCYlYRIHPcs5rYvryBdLMiUqFfIg5OikKvXV2U1eDLhUe7XO98NeeuzDhDWAPWI
         QnuQVLgCYIgfFU7cx8eu4CtOq4lJlb6tFsKTYvp06hmR3IiCBJZW7KWhlUdJbzPVRTdA
         eYsXfvaEBm9NaB32lk+mznkJIv83qNCWC2WgAZq+8/imkobxI2T6st4IR8regQ0FeEfq
         tBhA==
X-Gm-Message-State: AB4q+uHKj3M2ZzVx16EuQ7YP5GBvGon/l01S0FSrm9bZK0+v4YTvQJMM
	1sSy6d9/UzCvFaTJ73gYltlgm36IKLLWLi+OgfP1//Mfk7IQgUJj1Wc3GJZySQ==
X-Gm-Gg: AZFdTZfVKTMtuYjuDRjifAbVMDAUuTaOQLI/ebE4eJYU+u6zCt2b7w+HeBrKYn2/PA1
	Xc9fKPPOmdAO6NqZ7u7i328OXBt/1Vbq5YioyLgGQJCsbfrcUjSOR6suAaOoLD7kuDAyFk6qlxM
	oHKCl+6vH590T1Rt3OzjslC7GFYGBwaWdj0/Y+QOlzRnWKP0kqUuD/oEH+l8PiYGZY74Vx6XFol
	Vl4k0k3zT9LBxo1kIB4337JzEWzCA8hyuaB2c7lrQNvRA2HVTsu4y7wVhy1VQmsPIut0+DERIIy
	EDZQ8iNQH7vQPAsjv4tlv6GjzHOS2lRN4el8d2Iae3iT+MEJ8OUPMOrfrx8hNc2MX488FOjcTGX
	r44VwqTOc87G4e8/naKvcVS6oVTHqHlDycytrPxfh9orOiYRaUn8J597CbICi/23SR3WLN00FI5
	a2/kJE71w0OYBFnS0rwCs2PWKh6ulnu2QwVsUBdRPrdo0wU2s9+OGLXzXW4H7qtlLrSLnjUYDEZ
	ru6c0lJ4cMFxAcaXXI4yPU6difOEe3rIoEf32/2gon7e+p12ibd6TqkAnNTmALSf+qNNdD9T0xM
	0whvYO/MgiXpVVX7z28ruCvLQ+UetdgKNfVSjAcXi6lCT0ujZEvcLytoUfaV6tgap+8mZH2O2rn
	/uaxaI5UdZvKTgwlQWMrdp/rGdiZCVvhtwswCtafwekIVd7UyVALrhL1x8FzNMS7Ly2sjmIM6HW
	YT2x4lztevcMC8Vu1j7+xV4QDGkVn09s+9dPawq5lIhA4eanddK3rcYbQrtns=
X-Received: by 2002:a17:90b:3ece:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3b8e0723b06mr2112582a91.57.1797115199780;
        Sat, 12 Dec 2026 14:39:59 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm9773203a91.16.2026.12.12.14.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:39:58 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: devicetree@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Marvell Dove/MV78xx0/Orion SOC support)
Subject: [PATCH] ARM: dts: marvell: orion5x: describe the SPI controller clock
Date: Sat, 12 Dec 2026 14:39:55 -0800
Message-ID: <20261212223955.127814-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The marvell,orion-spi binding requires a clocks property, but the
orion5x SPI node has none, unlike the kirkwood and dove ones. dtbs_check
does not notice because the node is disabled in the dtsi, but a board
that enables it gets:

  spi@10600 (marvell,orion-spi): 'clocks' is a required property

The controller runs from TCLK. Describe it, as the other orion5x nodes
and dove.dtsi already do.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/dts/marvell/orion5x.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/marvell/orion5x.dtsi b/arch/arm/boot/dts/marvell/orion5x.dtsi
index 939259c57e05..0c3868a42cf7 100644
--- a/arch/arm/boot/dts/marvell/orion5x.dtsi
+++ b/arch/arm/boot/dts/marvell/orion5x.dtsi
@@ -82,6 +82,7 @@ spi: spi@10600 {
 				#size-cells = <0>;
 				cell-index = <0>;
 				reg = <0x10600 0x28>;
+				clocks = <&core_clk 0>;
 				status = "disabled";
 			};
 
-- 
2.56.1

