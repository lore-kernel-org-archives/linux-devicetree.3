Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376088;
	b=kQ+3vmeHRK6A7BINwuW5kMxm7ZS26PAjNwPIlvum07xJfM9c+Iby6Nw86Ivtkp9ABjXa
	 SDosr6nyxJGvBBiLQuHorKwZSzt25Nc643WXWVFIIVlFq9LWIYdIYGvP9lZW1Nj0Vz5Zx
	 mOtkW8NZcteJ2jVwoiqA35GzAhSvA9N3uLBPzZkMgEqhmXtfQJocREIHCVtBOKXHgXrgi
	 5hqPy3fvZfGQ3cjDxSSs4Y19btuIvCxgGySXpskrIPG1uCgCNy8T1i5uJm2vhxskLhuDi
	 fo3CiiFqAHcKxsxD2YVfLGi6ZHGP1+wnWH437cWm1FXEU84yYihYJO6zCmHZ1akeIwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
	b=Rn191eef1aGTtEpZsDjBFgtDXGrhJYkJvgZ/ean735Kqtj5KxEjTC2UIJ2QdTWKRpMwH
	 fWjo3SbFTaG+53GOADzQ6K5zkulTTe9PML9eVIStqIH1AJkZfZHazoTqf7yqpCn86oPJH
	 FRQMasnixB4hIu9UnxSMBBHCDkpkPOUev7kkxqEywsXi32CtO/cWs5YszTMtUpcTBcEyt
	 gTd60q3QcpXLjFj64KBRRDQzyOgFjGkUg89Ig/O5LKr2qqRr/BhmIP++XTy8rLfr2+ic1
	 57G3mXLIhSR/b4tSREAxVEHC9yzH2w/4kVjz5NWdhFp5dqNeYlYYbdGJiGyOknOyCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxRlakWx;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD5C606A327
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 12:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD5C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxRlakWx
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7680015eec.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376087; x=1798980887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
        b=cxRlakWx6+K34bg7Y3p0muOG6C5YSEDGFkTaIaHxCxR1MIMdqtDcMRHsGrB7sQX/Px
         a4lDUnGxq/trjaMtvYFZGL6pIJ0or+iU2lxGefWsv96UGtTwzFqgSRmn6a3XZD4FtMcO
         1SDkZbZhdIcHq6vdej19NuvRJdCon8tiLIAxW2uI221SOscAUVJVieHH/ZmlxghKS9mn
         /ABcwRPwrs566eBidtmS91sXOVsT6rxiholkP5ZzIm4h5woruTm8eaCCW/BbkzqZLHMN
         uHz4C+GbO+kWe+Nnbdf0AtU6z35wpW5Ng0tLdzBqwLMV0EvXOL4nWmb+uCdzHR6+LZ+o
         AaWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376087; x=1798980887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
        b=fwAlZAbfJtSGYYn0E/Up+y9boFouQyz9X3qLPcLk/o5u45A9AojPZuZPWBC+ZGmdDx
         +qY16KrmJy1dw42Z1glEbuhTBHafJfkkPhOSvKpqiVy9pEMkcl20k9A/ihCONV0vJRHx
         wDXMJKrwo4ILTiJq9FWmc8wgTij9H48nCs+HldKG59bgqiVtCBwj8yO6MbVnyplBXD91
         vB/kwuMO4VqSnNXh8C4izNJ8TkURPcmVJMX/EctZKw0fuB1sI5eUVT0tWLu7yJLztah9
         jDGGiPjpZ7xCznB48ITP2elAVOZloF5rwn6gHU6NKcp5lURyb3vmCbR+elMX4hNXOWzP
         XzfA==
X-Forwarded-Encrypted: i=1; AL+hErHsUEL/XIUoNuS+Gb6uoam+dsccOYzyDOcLt0GjCzntrykreY9H1lad+EypcRqvdRgskNH2h8n7xUJB@vger.kernel.org
X-Gm-Message-State: AB4q+uHAmvlOlwGvn4VGifTNebmPdrpQhjiEGFAa0juCzgFg4+c4rs6/
	tZxBSTanH+HJsz68YbawAKSOV5o2CYdqsprDNXT7OxoKyO6imPxNV5hi
X-Gm-Gg: AZFdTZcbC8e7tmyvW6P/+FsOhG+2gtQxr3skC4EZVUnbYHKUgG5UKG8Llibqm5GwyKH
	nf+2JIjGecijlvfahRNx8FxN8G1LNRw8iYB3nsH0wVOyT4l5BjyIcSXBWYispRsjxcbh2s0HZA5
	rtbtjnGZgPS1Wb5gUEzLM/mkLu1JuIb3epuqo9Y8lqg/wjVKRtFwmvPbOityr0Jq5+UG6wUSAdr
	5/UuM8+JLe6MRaULbTgPPl+2owyyXUrLNDTHQUAw8ocGH8SJAEWEUlgCFEkOdYm8/wTxFczrUod
	UIGx66R/ueeG1AFn0V7vn9h06cprqMTIYaoSll67gWrL5gv132l7DZUqoZnqM67jHD5ExikCRju
	pm/zxznhCDo3VZiA6QqbpZdHznmMW/Q1Apv+73HIQSZg9CmtIujVvAvz7UShY3El33+dxJFMJip
	zfLPu8Gg+ObEDV0/i/JFjcGjWlUl1KuXzqFeiitOJFHRzSPfNIGrtSia3fC2ku4+EijuBMfEVnX
	Zsjj9i5XdqlmBNQ4nDiEjXDv58HdlQzytOZ/LZ49KXrLFsunP4cUHx69W3WW0kqGFZiz6tuUNnq
	fG09aGo1dziFUPU+HvnPN4sudZJyBbg7DDaXEJqunN0cP+RaOxWlZW1fSoAJNLutEjxkNjaBCwt
	0lGKXB5rVS1oWCsNPrKLQMS3XOqbOV68PrTJ8/QsgVBbyAaGnI9eYWtF7SqwJPfyD5os0W8eI6p
	58IfbPjYUczT5VmTtSz6vBc+1XPK4+yqk=
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr18633345eec.23.1798376086828;
        Sun, 27 Dec 2026 04:54:46 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:46 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: arm: qcom: Add HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:29 +0530
Message-ID: <20261227125433.396-2-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

Document the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the
Snapdragon X2 Elite X2E84100 (Mahua) SoC.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb00003..df6f046a38f 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-5-16-bf1xxx
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.53.0

