Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320822;
	b=j+L9elyayp0eyZ+3ozVW6MvoL8kHxWrsgzQTdVkfSy7AUK5CyArgnDasM68mS7UbMLbd
	 NjUoKAxbwYzu1hYV5OF0KZQlLrbX4EEArzYBnLMd1LXdynmaR2PU3kt5BVeDa0Tiy0sUC
	 1nBTZYCjy8eXTuuSOh4HTkARyKyag6clE3I+buvS2iV+Hn1csEDcqCrCJ7QJxWyrM2xe7
	 J9LyIjDJV+O7QXo8OFwdmO0SWIsc/2JK6ucS2Q7s5m23oVkaVltcpAgF5aq9yuY2G3Bs8
	 sMBT6NVFZqMOkt9RXa6AP35m4Qmhv2sIN2eCx2CAzKTeM1XzMA/MtQIFrxYamFR10FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
	b=rMbDbEudnBO4dgSrjVYPHBbwTHLgul+nyXX5A4CA+tlWsAttAgHrvbcugtw5bzMGRthA
	 DP7z0EkrIAPMnRgDDnwGaK2oQKb2/iHweCC9Nb5epevWcKqhucXqsUYZvOd48AbDskr5A
	 5+lxnadsU/NPb8dkDPZPHNgG0a0pLz5w9ie3giH4/tycHBIAjrO/D2IjriVCCGkSroQwE
	 qoBvFUXtj2HxKMacjBDcEttU9+52YFfYes46dX3cjxwKSr0PfEoLEml/ZoxdZzeMub1+s
	 OXsqsZk5w9GCly/TLoMwhHVuX8L7+JpqTb7taTgp5OrpON5BTIDDX80mG2QYRAvygLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scJYZWXS;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7994606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 21:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7994606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scJYZWXS
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1d6231bbce7so1383547c88.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 13:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320821; x=1798925621; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=scJYZWXSBOlqpVzs4EAjbXkGpasownwZFzLsvBD/NkgKsrxXVxUgQ/vO1eIwsURXJi
         KStGZyxBxP+ooxx+2VzZhmE0K5MeLOQOLEpCntAXErGD0nGWNYclvVAWV1SBx/493ULt
         +e1XbAuX5NBpsJlRzIM4CDWWzNQEoCi6CY2ckea46tzUoE05cSE4dteLKRDGXB0V5ILF
         +JJZ36DnCpBlc5iTX0yOr+RkmbOmAuYJhdj7LzPmDheREzKpjRjNT4vY/k0eHJDQ8ioU
         +0GpwZEGa/V7uotG4lRExdproFTK9iAhFo95f+2LaPVhPdQH+PaQwCJn3upu2thNtU4+
         CU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320821; x=1798925621;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=RIkrZQGlF6eMiXICNhyBmuG74/P+WyyiMxa5/dDwxiMqEAlxc16+Qvh2aMHFUiVH41
         JEjehuiTI/lK/kHoBNREJjOtEU975Sxr3UgXpYmlzfW4zwyny4ZfA8lwUFg+N3iIZGGQ
         UCaccIcC8THQcTEJTlHGfBpNBKSMGcaXV4a/BWBesRw8qm1HNriHKL9rs7XIOCFaTaAE
         Hs5u56AMJ7V98mo9F+Zvhm5WlvCbi79f0+XLS+KC0uQKPXmcIy1kGNvgBs9Bm2X6UjBj
         VRy8dH2apHmrPVKHOaBWdIDswMvkdYncxd9tNI0z2+p4q8oGXcY4CNrKFxR0wXZs8ZWJ
         sS/w==
X-Forwarded-Encrypted: i=1; AL+hErF4x9X/k9c5GVpJfY7uf7wF+QXJez4p88eai9D2gy9/WP3z4ifBSxcoZgAOkdinoj7TJpd/RzS7MDMG@vger.kernel.org
X-Gm-Message-State: AB4q+uGSdhDtUZMp1cNXdMOXL5qduvE+bDPASu36RI2YB1ZsoeKRNFUt
	Qbkg/DzNP+GGcRiMux1scHo9Sqa/v9o/yJ2aGkW87oPfUqA+LA76bGGCmnkkzw==
X-Gm-Gg: AZFdTZdWiXtmQb5U+vkjARkaFdlX0mGnBlUsA8flYSI64aIg7QcHuLVErZIEhUdXvsF
	U3iw82hj3oJk/NmN2BG0Sonjiov0d+xggFH40N+NTiW2/FvUeuJkR3yn5k2sFG+eJEydG2F7bfq
	2RLqNtr3ybkmpB/W52hiYhnsruv1y6vWdSFwY60o/AlSL4rCSAO8lUPp1l6rS9Ui7ouAbOB+JN+
	Yo52U4VEO+iw4bbQfAiS69zGUA/MCzZh2HQMemX0Ci21TZLUNC4VRmBZ7VJ7DZl8gYrO4eScPdS
	onTCe4gRXjAJtlU8LsjBfXzBVs1ZK5wFYCPCkTigil/N67DQZfvpvea7hPACRFdAemFdUAynzdi
	SRQoEzzXkxWlsjv7XQKIW+Qxy+beQ+g1D5WpcQBhzOBb/DOv9o2ylIQo+bKSKD1dckvXo7pfsBp
	4gLmfTQFPWTEak2M7hnJZwK5XdkLzXiPx1HdPiFtleavu70h6voeHAFSlKS9EZs/UaKAulo8qK4
	6fAQ9eQ3TFaMmiOvjTT4KMmkyjASe7WAiT3tGWDPfjsSoImE4hE7YPGvg5go0ijoBsSio3cP9OA
	opnvkGIgcuebzcmn4tW3r646RTkEp5nqauPG5fBYYhIaZ8efa+JidX6fn7g8adhcnfWWttCJvBp
	88mWBm1lLPt+h6DA=
X-Received: by 2002:a05:7023:c9c6:10b0:1c3:bf29:9e2f with SMTP id a92af1059eb24-1c9b373834dmr16269546c88.3.1798320820868;
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm59249201c88.2.2026.12.26.13.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Date: Sat, 26 Dec 2026 13:33:39 -0800
Message-ID: <6fcdd8397a4c5eec22b7ff32a02c39c8@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: input: mediatek,pmic-keys: Add MT6363
In-Reply-To: <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Venkat,

On Sun, Dec 13, 2026 at 02:04:19PM +0530, Venkat Yadlapati wrote:
> Add the keys of the MT6363 SPMI PMIC. Their press and release interrupts
> come from the interrupt controller of the PMIC and, unlike on the MT6397
> family, are described in the keys node.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> index 140a862ecfbe..920f6510fb2a 100644
> --- a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> +++ b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> @@ -11,6 +11,21 @@ maintainers:
>  
>  allOf:
>    - $ref: input.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6363-keys
> +    then:
> +      description:
> +        The interrupts of the MT6363 keys come from the interrupt controller
> +        of the SPMI PMIC, and are given in the keys node.
> +      required:
> +        - interrupts
> +        - interrupt-names
> +    else:
> +      properties:
> +        interrupts: false
> +        interrupt-names: false

Why put interrupts on the parent keys node instead of reusing
"interrupts" and "interrupt-names" that patternProperties already
defines on each child key node? Right now MT6363 allows interrupts in
both places even though the driver only checks the parent. Looking them
up on the child node first with of_irq_get_byname() and falling back to
platform_get_irq_byname() would match the existing schema and avoid the
unpaired 3-interrupt gap below.

> @@ -31,12 +46,25 @@ properties:
>            - mediatek,mt6357-keys
>            - mediatek,mt6358-keys
>            - mediatek,mt6359-keys
> +          - mediatek,mt6363-keys
>            - mediatek,mt6397-keys
>        - items:
>            - enum:
>                - mediatek,mt6365-keys
>            - const: mediatek,mt6359-keys
>  
> +  interrupts:
> +    minItems: 2
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: powerkey
> +      - const: powerkey_r
> +      - const: homekey
> +      - const: homekey_r

If DT maintainers prefer keeping these on the parent node for MT6363,
then child-node interrupts should be forbidden for MT6363 and this needs
to reject a 3-interrupt configuration.

We will also need to coordinate with Angelo's SPMI MFD series once v13
is posted so the keys child node is described in mediatek,mt6363.yaml.

Thanks.

-- 
Dmitry
