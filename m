Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651185;
	b=qU6zCKy4sN3bOaqWIMBWVWC0e/96Dz7M0V80LuKaJPg/egzkzjfpkvBWrj8nHkcpH9/k
	 1MECfsXkxGT4abYuqzNlq3OVazd8/kul/hTsovPIUwmNPuOhLr7epdDbBi1p4qY7nSY0W
	 YeIEvp+q+lZcGHjrDnsA5GuNngtdm4DQWVkHifxvpmw5NFdh4j7AB6Bp6w7+RPSEneqlV
	 MdaygALR+1yEyX6ePLY+yeMoclyRDe2NXYtSdWZjltKJYSGaAVDmhcChZwmosh7+/oEva
	 BBBbdeQQkH+mydrptEXCMz0PokiQ6mPuk2PILf4oYqBCOX0ZiOmO2O6vvVWBaUnx6nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
	b=jWQnPA8Ot7UXrBDSHiPq60DH7jdQ5b8YKYIx6l2gob9nQMletpZfTkgwgXlwGk9Hzuxs
	 6IWxiFgI29MLqghiiIcXkWkdiFpodXeIFlFKX5PdCLJG3cH2qjqggvg4hHBkGWX1agjvK
	 X6WWQ3VPlmrHlBatdCyQaTQZNhiGZ7TYgKzrmVZ7sT8pT9CSs/S0cUnQBKfWDghkIJqy6
	 CacdO3sR8jlnD44axpAg/fj0BGpdkiZrXKCw27YwH7mgPeQHabMcI6fPX2zRaCBaRZNHL
	 oTpVpn9l2l8QJmUxkQ9gLIQHKX9JY3gKHNXQyVquzXmXSuZiMfcC9KU5Dkotv+gEEQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCxuv0SN;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE691606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE691606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCxuv0SN
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1785462a12.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651184; x=1797255984; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
        b=NCxuv0SNicErorypMShqxSpcWPdvbJd5A5yyifET7Rn3w5dzXxFZw9MM6QO+a16kgx
         Tgg0MXBIcS4MyqzC+N9Vm7Q1piMrzHuxB250bpGsgsublbs7A1hcvK1UsqSZM5/MwhcS
         eoAGSSwzIs4icY6z0dmTdps2aGB7VXFCkY6U8usmB0l1uT+EhCSt1aS5bwNbS04XgmOp
         epCB3NCdgU8JbzvOv1PHOouTTBhop7G224H8XGC4FJAAIxZYao80zJWe7HtBpPeZLVUx
         9UC2aWlYOUmvUfgDJeXz3F+0ZiQ8X/ZS9LsMTIBgsnV9AqFe6muR7TeCkw0cKAY+I1UP
         LfVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651184; x=1797255984;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
        b=xHv35xdAmzVDqZ7Z5MLVX3GuHBnYhfRGD3JO+NGaUQj2aX01RHbzFZYq1G0YYjYSWJ
         mB045sJhVwML99Dn8zzJz6HTbXAHOOlPaZJb11RunwTS35gYzIioZT+5lk/DlfI68W68
         nE5f9YCzNS6pLPXHEpPrUK+mvPgcVJgt7UtONUmIzruarPwhQ/lX19DGKOcuMsRyrH4N
         mXkWxoulAdCQ8UZVc3HcPpfVcPvFiqdcaGF+X+MHglEqTpHQhDPvVnOJxu9Fk96rbfxJ
         uGHnYuCjm3piQNjMRnRkgNdjQdZEj51nVJ2NTMc75VlA+vsMIetUnzPBNrdo4fbS5O7w
         GPpg==
X-Forwarded-Encrypted: i=1; AL+hErE8r7UrnYohJRJDgmKMEsKCvkHCI/t5/giD2DvOTuTP9YNdPX01LioDPwgpE6zoBsAsFRWYoghCJX4I@vger.kernel.org
X-Gm-Message-State: APuU4Z9S2KUv0JOtM4XEt79i+rexPMRlyuHCNdtC/llOBm8pjH5Y0Vci
	nN3NcDt3QdT6ndDRIAgeqYyf3H04MSHxanx0wRjptGHnQ/v+W1+pE3h9
X-Gm-Gg: AZFdTZe7A8BrTGd4R54Qyui/Bvd9iq0+2/Tyuil/FKVNJKSuhC52/hYaPRwRkMKxLif
	Fow50C0JaFU99NKzeEnzc9Lc7aeNQORGhSemc1TH8uQ1YgjLuaiTH9j4wrpIFZklhptBGKB6iOl
	WBdZUT82Lg7QCKkMGJJE7LlgNmsuUPwk1533od4tvuqOYAhzAUGRk9bIQ87zqXwhWCYdPxyT9Ps
	OG9ljVZoYEc2QE6ZYgESCnXYRwv7J2KauaTDTXFU/gAMSbmogwZ2bbpkiruQPrzs5NhZwovrWXs
	YlC70CMDAjFjPZ+eo13Sh6jBEm6LqtAsPuqhvsrpK4chQFzaS3+WilaelUGdC83TdsJypaXsPcm
	E387MdFvWnj4XEoerQ46it93+tLQ9SiV0YHO8LvbpnAn1iyVy8JvSzojf9sBQnc4S5vQDnaBFDQ
	Fl54YqC6eAp1ma2BrIaW1L8WOzo5/CcfnmBmufJxKkob60OcgTC8meMUISS1CeUBj1C40cQv/cm
	aRJ3fps+xhpO72vXbgT8TkDm34xyFRyr7/hPMgtQJlJFG/eeyoLyVPhwuoFdcXRf0X1aNl9kibG
	+JerkQMRLhxERLrLSgHQ3rsgAMPdOZnrNkRW3BAY1Y9xZABzbhqC
X-Received: by 2002:a05:6a21:9189:b0:3e2:1823:2b46 with SMTP id adf61e73a8af0-4155ef152e2mr11642998637.6.1796651184134;
        Mon, 07 Dec 2026 05:46:24 -0800 (PST)
Received: from localhost.localdomain ([2406:da1e:b54:9800:fc97:524d:6edf:6a7c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355c744sm5242451a12.8.2026.12.07.05.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:46:23 -0800 (PST)
Date: Mon, 7 Dec 2026 21:46:10 +0800
From: Jianhua Lu <lujianhua000@gmail.com>
To: me@dawidwrobel.com
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 2/3] dt-bindings: arm: qcom: add the Xiaomi Mi Pad 5
 Pro 5G
Message-ID: <axa4omOh4AzbW2LP@localhost.localdomain>
References: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
 <20261206-sm8250-xiaomi-enuma-v4-2-1128494edd0e@dawidwrobel.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-sm8250-xiaomi-enuma-v4-2-1128494edd0e@dawidwrobel.com>

On Sun, Dec 06, 2026 at 09:24:14PM +0100, Dawid Wr??bel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> The Mi Pad 5 Pro 5G (enuma) is the modem-equipped variant of the Mi Pad
> 5 Pro (elish) and shares its board design, so it falls back to the elish
> compatible.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
> index 23d12e07e20f..872c5b49816f 100644
> --- a/Documentation/devicetree/bindings/arm/qcom.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom.yaml
> @@ -1200,6 +1200,11 @@ properties:
>        items:
>          - enum:
>              - xiaomi,elish-boe
>              - xiaomi,elish-csot

I would like you add xiaomi,enuma here instead of creating a new item entry.

>            - const: xiaomi,elish
>            - const: qcom,sm8250
>  
> +      - items:
> +          - const: xiaomi,enuma
> +          - const: xiaomi,elish
> +          - const: qcom,sm8250
> +
>        - items:
>            - enum:
>                - microsoft,surface-duo2
> 
> -- 
> 2.56.1
> 
> 
