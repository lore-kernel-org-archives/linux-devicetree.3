Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538371;
	b=vjoOJmobSPikWnL/RnSxuIhUVft14STO91a7L1H2gubbcjBTCXQjdERqNTIfn5eo29A/
	 77vH2Et8uLbqTqHY7s/4QAEb4R9QQLZ/J39Tk4yvt/bQLiw4GAAvx1KivlZP/+N2rNf9A
	 S61nguieAIm1lb1iiVc7WpU/O20zO/oZ5OQiymXDEKjXmeB3l7oELP4OzCmOImrz4GOGq
	 tuFhIWDjPnJOX6DON2Nzud+NgEx9Ii8xUmWXB37XQIWz8WuGsx30OTO0jH67JjCJdLgZG
	 ww+UyKYYE9ZUf+pjDbHU8kQXg65Tx3LXTE3Nlav+UOtm3y+IxZQaA0gLiXC/LLrrhkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
	b=lxyy6dfz1RhbLEFt2vhK9Ec6p6TdSY/MQ90DzsA+DMdNlITmI0nJ+rZBgAsy7XOAXgki
	 iWZ1HN2mFqGCb2LDNNMkwToprE2EZy/5wJiZy0FDx7aG3KaB4we6Zto99r0DVhoabOSxE
	 2NnSj+xCvVSAv2HKhPiZdblHq/OLaK56zdtZySVgaY3dmltPtV8rKtl11pTqapiAsDS2q
	 aFGEnBsmc0f/eapmdy27pNFLRYrQNlgjYGsPQ5ilRvYj62It5svURxoqJsqYAyzLFJFfh
	 gAii9ilXLUs7L5sJqAchuFTKcpStEMSN4P/s668jaqCG0bfQdkDGjdiGjINLMTiWLUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QPsq2OJm;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE09606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QPsq2OJm
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so9561735e9.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538369; x=1798143169; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
        b=QPsq2OJmeE6drdGBad5jCLshh8ufdQUsDZbiY/7ydtRmme/+YPfvmfCepPLbrxIj+8
         wuuoEgFE2Nsj6wISQQbz718zOIAn2tzmXwjIe2FWNoWpyKKzWX9nDMc+pXhSKeIO9VEZ
         /Zz+l66Ns5g89PLb4Xa7E7hYwcMrRPWY8VnTnGTPFUUe1IS+rQRckAoLtXWSoif3LMZG
         4JVO0rC0WNlaHo3MNIlDYBc0OfwvbWK7Q85E8HVm/pQvAKjmsnB12+Y8R5N4F3n6YG0L
         +zaIxh9vAdBfoixQOGkXSuZIx3i+CdjO2FlbRAZKPiZrynukZ9DWI6ruBqgZP1BIhHW1
         x0xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538369; x=1798143169;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
        b=RUUn6OFRWcVAE096tXwhb6Y1Wbo/JOY5htTI0PYiDr89jv8gt9Xal27l476+CNSbnQ
         fZUilRgOTTtLVKXE3jP+K6nZ3/Rg0VLq1Jlb3SH8GK89RnQFSBov0IT1jFumep2GPyT7
         eMKKFKyT6+qqNnqJgA7pdocRTZR/JhGZncPjv/hm4n85TDh6+6iQvX0zhvMD88NooRb9
         bDhmm/WQQLj5wXqUb13ddJF/eWdeok8Lp2BNsEiIlqgscXc4FeaJv8MWk9GiYONqHjTa
         mZ9LWx4QtfKF/jxgwPwriJ1y0NgPXXg7lvpklFIQ74pW+2n6AVgTHFeSRRaAM4QXgEmn
         066Q==
X-Gm-Message-State: AB4q+uHOiH9vI+WyEy30KWrYZtJ5+CijHPp+s3ZiuZw2SvZ1t8jTi3df
	o4pJYht1eRoc6+Po+0vwAOBTIjskVu3FzpumCeK0Tkmvqw7zmfB3udBBmDHjxC5ks7o=
X-Gm-Gg: AZFdTZeFsMWXMnftqR36YlxPkAuM12s7QoD/KG+rhLhuqmNVgHNVndsKzqQiOqQ81FM
	XkmAZwq8OZ+fkuf3Vnixm+TAcVJSgCHp9tJeSKL8IF4tjGBAS3oMDod0TkREKxpgdhKMLvqbal1
	CsIlndoTH+1E7qxcCbE+6rv2lU7FzTaRFCDFx4uuiU0OaoOwLEeXN7gL1Z8ZyReNRGr4uObhihX
	/Lqd9rsy1TtYS/J/Fweux5CeTJ1Na5y3KaOwrg98Fc18cmxk+tlP+eelAbvr965te183moTL4Kw
	50+1yKdVnXCpvjAK3716LK9bIhQORZ2IO4UuRLB9QCTt7TvoLb6M6S3eaBUVsvfiTSYEfu8Z03G
	54bxmym1YmoHTPm5P/aEQYojAIKxWqdH2H9b3eDqXslC6dlN/gU/Kakf0B+B0mRP4klpRIwa5WM
	bEvlQuyRKH3aqEzRFdAxQzXHXZhd/Rgxj37tWGyujt1UGwdDJ27y0hhTEuLPxTSjvVO24xl1yJ9
	AoqsQbWt6wbEnz483lUhZGU7lcizelg0Mi7vvhgEieoywMc4DEpzY20f19LdAsJ9BzfmZdmkfnm
	r8U0Tmh9Zn1x6/L0hJVAF3WIZmwU0hHqk2g54ILO7QiJUQcajXIwxhKyQ1S6U2WfW8d4hg==
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr55194135e9.4.1797538368554;
        Thu, 17 Dec 2026 12:12:48 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm250889925e9.11.2026.12.17.12.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:48 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH 0/3] arm64: dts: allwinner: a733: Add DMA and SPI support
Date: Thu, 17 Dec 2026 21:12:41 +0100
Message-Id: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDQAxA4atI1g04GX/Aq0gXUaOmUJWJLYJ4d
 0ddfov3djAJKgZVskOQv5rOU4R7JdCOPA2C2kUDpVQ4ciVy6T12X0ZbFFlykp6bjMlDTJYgvW7
 3rn4/tl/zkXa9HnAcJ1kcN0BwAAAA
X-Change-ID: 20261217-a733-dma-spi-ae52efab4a23
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=959; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=qcgPdhSzqmWf/SbOParjMASa0ujKWNanMbHxb8AC/UY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvbvOdX/zuzSn9xWFurtxye+Z86Xeds+LUivmV7/3
 Oczp6JFRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACby/C4jw9VDEXufdFXu/3H1
 ivjW0Ctc340MFIrdPx1oCw9fyaPPLsTwV26a/KGgu/sO/3ZXWaacpfOXZ5V9Sa7UR0vpOg3Nb/y
 fmQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

This series adds the DMA controller and the SPI controllers to the A733
dtsi, then enables the SPI-NOR flash of the Radxa Cubie A7A.

The DMA controller is part of this series because the SPI controllers
use it. The request lines of the UART and I2C controllers are described
as well.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Jerome Brunet (3):
      arm64: dts: allwinner: sun60i-a733: add dma support
      arm64: dts: allwinner: sun60i-a733: add spi support
      arm64: dts: allwinner: cubie a7a: add SPI-NOR support

 .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts   |  15 ++
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi     | 154 +++++++++++++++++++++
 2 files changed, 169 insertions(+)
---
base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git sunxi/for-next
change-id: 20261217-a733-dma-spi-ae52efab4a23

Best regards,
--  
Jerome

