Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900442;
	b=I33xyu6uYZjLVdpAZj9jgJI+sMFd1Lt6Ny3uv4hybcHlyPxCvvF9CFbuTEdi1vne7W3V
	 e1+INdUoXHy7qnfFFrqH9a6TiGNcAmFYeO6iE/BBMM+7qHLnLLMNLCCNUwsDms3D4BDeE
	 4VgZK1MN/nsSWpHgcopSPbNTU19Gs+5DKfJPrVBQbJsoF9dOq/C8KeSmNSgEub4Hg5/On
	 N+SqWvnNnKgz9GFgR2qxNWtYL2hHv4dDoSjhwKKuiS2Yfq4NK+oEgAQ2cHWt2Oxi39zo4
	 P2k2dfuSFXH2wveqid7h1p1r2u9NHco1ucEKgsvRzd+eXYqCVUJI1SOzP/l1mp+VlQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=hKqt32xAEMMFgya7nfrd2E7MDgGbdYpw9WrJnxXMr3A=;
	b=lkrLK0lszLCqa8dsLyjhpqUiJTvyAIHxaynSfnMSBEZ9X8kcAnfBiX9fqhc7kL5pwMj5
	 1YEG9BnQJ1BIWMvIjbYAFxm9itogfY0egh0Sqzgf4wxKgN5N0mrgxdupuc+JyZ76O2m1J
	 QEolZlrcHsWM76vxyUHnYzYiwLnLiKIIMtSjxajLaaxhDFU6hslPzLoVwiI8nPpnSw+RT
	 uhqTHdWHZH9dudq0+D6txIYpUt6CSSzhZYA/2VABPAnTsXOL+n02KazfmsXUtl2nqWL/9
	 q42ye1aiuX2RIaVLwPT6dRlMOGbg8eJLzAe3QL5t2pffg5FwTipyhIUd4v63ePg/ZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awEXuMpQ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660FF606A6A0
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660FF606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awEXuMpQ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so79774185e9.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900441; x=1799505241; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKqt32xAEMMFgya7nfrd2E7MDgGbdYpw9WrJnxXMr3A=;
        b=awEXuMpQY62UxLe9YOcjz9No6FmiRiIiVXoVx9cfSPBhixOZuGmUTDggg1k+7CVAYI
         zqQv2kdG9qe5PWMR2OJO1YtN977dVpOk0fuWxTSZzivBhmdA04L2Laqj8WISJU/iis8d
         Nqo1EcsOvRX/1lLX+c+5/a0NkdcwoEhc2ZKSArcpV8C7YdsVgcTzZHIE16Y7q+15FAZY
         xVpAK8fo4ypxtLwYtvkK6oLn54RBpAwRV0eVXFIX3fX14EGzkvVCnGh1vhiCJubIeiQV
         cxqfgNgSfyxAZtTAcbZX4VMU3ShbprzWu6cTIMo4lr0x+vVfe/fkDV1dV+udHfp+oy25
         msjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900441; x=1799505241;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKqt32xAEMMFgya7nfrd2E7MDgGbdYpw9WrJnxXMr3A=;
        b=eeVu6R/CdtRwCtgVOIAWSCy8zX0vw2UrgH+gJDr5LruQbznDncZM2jaQayf72j+eQ8
         5ZT1Gjy1s1Q1XnQQpE9xRSsZtv42COBygTQTy/aPRBj2FldfgHII/eCAZf8cXE1gLys0
         6D28X9XJXP3eiGMucFjI4KVUUVGyNsOU/22ezsXqeYpTyz73yuKaDy46TENLZXlXH4/s
         LsjYfZg3sSlEsND6ZAAXVGEU5Y8uMeHMJesLM0s9j3WywN3mrhXofHTseP9gE/TKfdI5
         +9XdfbzGRLSkcupgDez3PIrcj3cxNyC1KEiJHIwOq6Oo8t7hjeZJy8Fspd8JXvioW261
         hIjA==
X-Gm-Message-State: AB4q+uHZMlcNoQDrOKWXnnJ9abpYDXzu0eYfG6Cwc4s/QdONzqhEj+Su
	AxGZvZ04HAJBbA+w/MvD8xbaUS/uYS/6PaY7t4USVKRDptX9o43xslKt
X-Gm-Gg: AZFdTZd62UABvBc2jQxvUhouqLbVZEIq5jMAAohJqcNTPzlUui8Fmeqvsh52mnm6vTU
	Am+dVqi04hoysgbYBxGqwIH+BzFv/eFEls7Eb82m+Lt5u3oD7NFPgIa+3KKhIJoue+TxQrr5loM
	tmzH5S5FZJnXDzw3lq1/z2+fX3xN9Ap8xZmN4zXFJXoMU4iEX1AcFtQoYQ95+lFMjCkYoNEZEOs
	8DQZGHgOdP82SyxBnnqq08nIw0bTI/q4Qzi0LYlxk/P1RFtalc6Fd1QeMeLSMRGa9w4SuVW1zJB
	ukt6KF4kydRrDrzEBNR5iA+KW9yPtexZoZSfxtUB+41ggVCisUUq4YH+QqgnN1RIw5PeJG4WX1U
	nqe3XgA5mCKt+nyAKvlst7tFXDNNfHYsYE5hjnLqe1mbZ74/NKZE0eKB7Eb9BR9N0ap8FUvRjeh
	kZgCGK4hQ5IrT6YIiP/JBOPtGI20qywaNIR6ccq68ljoySXbC0imalzeX0vboreXjN9gcCRLUOt
	OP1yLizhHSKJwQ6rMfU1vUV37PAWTUh55cceN4Pi1XdpaTKeDqk4dbyM+z/vWtia0eBXyKGHuM2
	pWO/bO7BOh3spgi2P0xkNY2dBftihNRVe0/vN0Xftd6VCFrxIHcMOnzdat7IGO+qdED5qA==
X-Received: by 2002:a05:600c:4e55:b0:4bf:47ed:6fd2 with SMTP id 5b1f17b1804b1-4bf47ed7361mr113981635e9.14.1798900440809;
        Sat, 02 Jan 2027 06:34:00 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm916980685e9.7.2027.01.02.06.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:34:00 -0800 (PST)
From: Jose Manuel Delgado <jomadeto@gmail.com>
Date: Sat, 02 Jan 2027 15:33:46 +0100
Subject: [PATCH v6 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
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
Message-Id: <20270102-magicsee-c400-plus-v6-2-e090d6a74d53@gmail.com>
References: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
In-Reply-To: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Jose Manuel Delgado <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798900436; l=810;
 i=jomadeto@gmail.com; s=20270102; h=from:subject:message-id;
 bh=hjEsxWRj/UTGHTRC/lPd5MGF+sPA7bcRHFs26N3obY4=;
 b=jtZp4JUGLX8Fx8gra+8MP12LGNO7VnJdteW5jgd9DpoYdl9/99BqbZZacntggUnlkh7Vz1ap+
 G5C9ArArkfYBKxNsofGfXyDyKplykmo3cxVu8zLPXrlMciT+ZWS0lhv
X-Developer-Key: i=jomadeto@gmail.com; a=ed25519;
 pk=6rbeOYZ5L5xTv+UcgGvzqAev1CQDmqqEb+7hwO9nPJ4=

Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box.

Signed-off-by: Jose Manuel Delgado <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa1..5e734be14b45 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -133,6 +133,7 @@ properties:
               - khadas,vim2
               - kingnovel,r-box-pro
               - libretech,aml-s912-pc
+              - magicsee,c400-plus
               - minix,neo-u9h
               - nexbox,a1
               - oranth,tx9-pro

-- 
2.98.0

