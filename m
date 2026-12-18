Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588253;
	b=l9bE+2lNqXOZJChZ4eFPudf7HLhD7JvGWuWIHETiN8k6bZl0KByjb5CdI7puxZYNSKYm
	 4zLnTxxrjk7PdIZBnF0fJ7l9qbSFwyJjq3G5hJZ6h/yGG8VIl0Oak7Gdmw+qe+w5B5yUS
	 KVTdsblMLb1nyyK5Md/WB6YWiTo3ssRBO4CmZvivrfzPktKNuXEt+bmLMM37NC5PQ9lit
	 QOk3zvklZ1LNMfiItc0N4sntQgTLq1al4YnSSoTkFv1xQ6+Po14VOO11Wecm3nWCr3Ssn
	 dTh0AG5RpDlKj2fF2o+lbpCUBQSIh6YotqEZAc2EyZDtI4Gxu6ZbdeYTzMVBtlmxRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
	b=LU+3s0ppUn2FbeDo7IjJg1yWFQiAg52j2GBEW6zgsG60WPD9AvGNcXMNHYQULEMmuDDn
	 66dLzu8aKvIIbwVxP4GQWSAPCPljDoHFlG5yrAgk4n/okrjZ00iPGNeJrmf5j30OUKsQN
	 rTbC1eVvkjPxsJAZY31n78vuJipPkG3txQmWn0bEXb4i7xlowyH8WaLbF9DxJoSRKlBiH
	 4huwegUsCYLbNNUrN5UZkjo4Av/6kDA9bFpkcROnoGDsutGLaEr3tcYBkTl7da7h5/8sF
	 N2G2AhVWqpSvpjS7mtDQ/moYjJ7NlbOF4yiGMdO+tRqGSQixJMBN/RGBUq1/boWyErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUIfUs3E;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E09606A337
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E09606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUIfUs3E
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so289093f8f.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588251; x=1798193051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
        b=yUIfUs3EamX0NcslVGwGmZH6fWbwzuq8FtWubQswdydRo6gNqA12ETxIdnaMobNSXm
         3hVG0NPah1rEln4LI3c9z8eJS5q5nBAnpK0NGB77eCzGJrDN7iwEMvsGMAkgg8JXCWsr
         S/M9fPSTzhfz4le65TKUTVO4dxITBa1h4e5KxE32rClH9NebSvhwbly9XNO75t7gCuDQ
         4xmT+dEUhXfmL0UQktdhIPIyTqvR8rPxcxwY8ESRl2YJ7tAHquxk3S8NO0hmeVvEx8XJ
         PqWbjeFcdRSu9kgViiInYb8nOrgDrw+WfSpxoFBRAM85zQt6FFSjx+zwfzC4Q79aVSem
         LxHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588251; x=1798193051;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
        b=eCopgr8n9VihxDFDrLRPjaUVGuTb6IG3LeC+0LvBIgdEPhJfs1rdWTfC+JyZ/Yg0sc
         dkuAGaHSneIg9j+9Uz2W3HYjqkZtrfguf8qBOWSLY77XQfxy21XMBUgt9R/ZiOJ8T6wY
         9/KuErKae105z5ERH/4z0B6CtDoZntwYOQWT1vPdo0alKWifMFx2ZaDJaSSMLKIx3lg/
         g7G3oDHTEQAiw4nXOCkCqdPzXj5tyaNFqXrhB7wWXt2naYUg1KHc2EZtNYZ/Pf+KARct
         2UAqH98QLZLeOr0GYBIDIDqchT80Zv4ynslKJfeP77x2U9a/VGiiz5rbMSohWugyrD8Z
         FVLQ==
X-Forwarded-Encrypted: i=1; AL+hErHjgPYgQxclUc3+t+m3+EMP4edDyKnkniEog0xHc65XJX2O5maKzDIn804jrMswWE0YxqDYutYio4Ww@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ1RscCRf/rI9P+88n288UQNXecgs4pe9yo0mPWZXSq8sDNFUn
	sSr4WjEWip3awPmLWcOW+w5kusWGwvMnjOPir4VshKAV2rdZztSpBVfZ
X-Gm-Gg: AZFdTZcr015NP0MHr545t6HDlgMr3N/DzjUZrBGAsTsPVVhwP6extGLoPJeY0MUbRBh
	UgvZN9LZqlWw27hg2HOtYZb8q33gcXS42Bneq8uOC0A0viteHdIF3f4c7vBMbWqH3kTl220eJ1P
	qUOFqgZjd0/OLTRWs9nptZo1jxMP/9Nm0MJV3qRk57LrHXE3VhhqJIUcmqmCTpFBxyHJbyu5Ilu
	eojPt8Gm9/I3w23nzdxDHAu7lltSyWnhxCGYlVuw+c4fqCEC39fFHyCV9Qr9EIcyzeQShK5AgIe
	p47knUCWKyX3TwC4A7/0EX8EjnqgqVUsPoWLVJB94GbKImI6bXYju+m10yGNmyqTKKjHnoH7yS3
	aMwem/t3MGz6Wrj/T3I91qD+ODdlsbOxt33CHSRefVdc4W9q0gDgKyr9S1wQ3/YSElf/3ki66Bq
	3Vio2jtSgU+MJi5hLO4TodRnZkZcT+DNxsAc80VcxSaN+MMrwXY0iXxxs6QCpSqJlPH7H7qFvVu
	vkcK0hoG3eM6PIS8+VYYi8ElnmtlrbTQkWBWLMM7VoIws5vSF5WAZweK3AH5v9jELR7rEhcVlN3
	bjJFrlwfO/ij4AvVFYBC25+qtmsA288XZz7FWFT42J7JDO9lue3dMEQgZaKzFwuMiQDaV0ZQPSP
	U0jNxOHjsTjm3NwgM+g6wekjOvbZa4YLtAtNYCkR52hq3qGf1i1qPTOYoSNoNsklrBBIIS9jmRx
	QF/ITV9/fr2Qc=
X-Received: by 2002:a05:6000:3109:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4eb856ac340mr10906194f8f.24.1797588250771;
        Fri, 18 Dec 2026 02:04:10 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm19799427f8f.53.2026.12.18.02.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:04:10 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	natasha.k@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH v1 1/1] arm64: dts: imx95-var-dart-sonata: Fix TPM reset GPIO polarity
Date: Fri, 18 Dec 2026 11:03:50 +0100
Message-ID: <20261218100350.1485761-1-stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

The reset input of the ST33KTPM2XI2C TPM on the Sonata carrier
board is active low, but its reset GPIO is described as active high.

Since commit 95ae1ad34565 ("tpm: tis_i2c: Deassert optional reset line
before probing"), the TPM driver deasserts the reset line before
accessing the device. With the incorrect polarity, this drives the
reset line low, keeping the TPM in reset and causing probe to fail.

Mark the reset GPIO as active low to properly release the TPM
from reset.

Fixes: 7122bf640f67 ("arm64: dts: imx95-var-dart-sonata: add TPM reset GPIO")
Co-developed-by: Natalia Kovalenko <natasha.k@variscite.com>
Signed-off-by: Natalia Kovalenko <natasha.k@variscite.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
 arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
index ed3e2e1b995c..549f1e9b1c5c 100644
--- a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
@@ -302,7 +302,7 @@ st33ktpm2xi2c: tpm@2e {
 		compatible = "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
 		reg = <0x2e>;
 		label = "tpm";
-		reset-gpios = <&pca9534 0 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&pca9534 0 GPIO_ACTIVE_LOW>;
 	};
 };
 
-- 
2.47.3

