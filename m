Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348864;
	b=lKleiGzTQpXCYFMltv9LtW/D0QHFBaX5jEdRem+FbflYRTvRv27aaE5UlGFrnqgGg88s
	 Sz20qpxGddCEOhnxxnh+DqWqoEFmSgaMuD8njXQBRvYAwSycjXAJD77ZOKi6TOgCI6QCd
	 7SbXdDTHqxC5Rb2xWplGa+vyWbXLOI+5BJqJjN0zAnFJ7KS0lDIAFmoMehNFg4UPXOBzJ
	 PQcM7LP8a2mMhGhvr9GPlt57ETevJLBFYMObWRfQYIubSq+yiNqewfH+92faeo8NlMv+y
	 nY0esnyJeTAe+NTdyHrrzJM47ikmk549gD1Q9UAtQIN7tIazM4l0HHZ6ScN9sTNcyAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
	b=BkQRjgtN/JNY5VRXDNphDwAbUKr26jlzC7fyv2NTPJHcIlywSrjlDJ3J4Y6pQjo6w9Y1
	 9VBaw4iNCSuEL+biVo3sxl5xwaTIdommfry+shfroou3qMvAjFqRBSITncg/ZMAd+r+Zz
	 9qP6/W5z+C2uZiRLeVThWs9h06R+VMEE3fCNUrNFP8vPVwuJfgISHmg1Zo3Sb8HCyyPtS
	 RF9ZwHblWw7fPW4AAtAucEhW9aKM4Y+Dm39NIHhrMjfqK3AQdHwOrlFm2rn5ckNu0qiCf
	 Z6HuJSga+aMHaPQAzNDlfra4iYfEYxCE+LihAPlyvyxbxBzQm9roYqml55+4A7PPOKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH6X7AYk;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44971606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 01:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44971606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH6X7AYk
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55bb7f70b06so31028221cf.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 17:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796348863; x=1796953663; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
        b=qH6X7AYkzTfK7EOEljvmRCy6qMP6xL9Y4od0x1V5ja1XbH+21JiYvw7O7gbOq5Lif8
         HT9bal/fKvih6ZJX5vUcd5TpIxfyjcr0a6hDmnxNMZByyy6wQcW/SzAuU4dQfqQzEia0
         XENGQRkifGSsvIBFQrwYYWKnQZpfk8GMe4UwOQFumeZvYDbNTYljGcecBHKq70oVhond
         QKhki1NqEqGvmtxW6K25rT8vSAm4dlIoD/0GjUX/7qWACwHq6v345Zpc+lmqkuxQP77k
         1m9FlREkyhpXiPRTtTP7WO3MY4fEjpVGWjF6U0RDXKF2jRBt2N2o6tMik1ojsLbW8EtF
         pomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348863; x=1796953663;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
        b=mP2cwl8VEaI+gis6JzhASS9cWNaT63PgNV2Uwq4Uj80Q52ZBI6TUxpXyOrTGy64dr/
         bkmPv905RqzgVus0l/osA+5Pbhyiy8mTKP3z4LDnbKwp3XQd3jZSLmPD5ap2DbI5FvaE
         EazlInxp3YJp50MrYlabpO8nkw7n8aRQJfnxUIMYEK5sMmXYKz/7gbBuGBiJADFyYWn+
         kWSJJwWYZAJmcwIeZH1E8MEEvGw5/Nfe/kLlqiu80cNlP9ueQxjSRo1IOjb+HkkZsBvY
         tpY9ST3R0pCN4BA5xGFZudBpyvGj1f5Gb1qZrRns1yFwv7xaqM/y9KwWE6SdyEyGXABZ
         dQtA==
X-Forwarded-Encrypted: i=1; AL+hErEal6nLIHUAB4Fm6gUPz7vDKfnSRwK1cjNSHTfZt1Qeh/6G3zme0E5ndptN8I2ZgcwSBg/eP/6oZ+hI@vger.kernel.org
X-Gm-Message-State: APuU4Z/72STlIIWUM270/6HZIGGcAHQUBCUYuX1GLWJD/GNS+Yi6dVyV
	ltiZJaTEZoiO8Ib8NBSmu4H8jOSokEjbf8dgVQ9UZLM+dh/mk+PgtCh2FY5ytPRZ3VQ9f8I/bIw
	1EqmyxD+vkQ==
X-Received: from qtcpa22-n1.prod.google.com ([2002:a05:622a:e2d6:10b0:536:52e6:fd86])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1e18:b0:55b:8787:dc2e
 with SMTP id d75a77b69052e-55e38d7e896mr7068521cf.33.1796348862944; Thu, 03
 Dec 2026 17:47:42 -0800 (PST)
Date: Thu, 03 Dec 2026 20:47:42 -0500
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
Message-ID: <willemb.116a9b9179e16@google.com>
Subject: Re: [PATCH net-next v2 0/3] net: ipa: add Qualcomm SC8180X (IPA v4.1) support
From: willemb@google.com
To: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Robert Ijtsma <robertijtsma@gmail.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Robert Ijtsma via B4 Relay wrote:
> Add Devicetree binding documentation, IPA v4.1 register definitions, and
> SC8180X configuration data for the Qualcomm IP Accelerator v4.1 present
> on the SC8180X SoC.

> Register layouts, resource group limits, and shared/IMEM regions were
> cross-referenced against the downstream Qualcomm msm-4.14 poipu/sm8150
> IPA v4.1 driver and SC8180X devicetree definitions. The corresponding
> sc8180x.dtsi node will be submitted separately via the Qualcomm SoC
> tree.

> Tested end-to-end on Microsoft Surface Pro X SQ2 (SC8180X) with the
> integrated Snapdragon X24 LTE modem over rmnet_ipa0 (QMAP / MAPv4).

> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
> Changes in v2:
> - Drop deprecated imem_addr/imem_size from SC8180X ipa_mem_data so the
>    IPA IMEM slice is obtained from devicetree (Konrad Dybcio).
> - Omit v4.2+ SSPND_PA_NO_START_STATE and v4.2-only SSPND_PA_NO_BQ_STATE
>    from ipa_regs_v4_1 IPA_TX_CFG field masks.
> - Set IPA_ENDPOINT_AP_COMMAND_TX .tre_count = 256 to match .event_count,
>    omit unreferenced modem endpoints (MODEM_COMMAND_TX and MODEM_LAN_RX),
>    index ipa_resource_src/dst using IPA_RESOURCE_TYPE_* and
>    IPA_RSRC_GROUP_* enums, and express .backward_compat with BIT(BCR_*)
>    flags.
> - Pick up Krzysztof Kozlowski's Reviewed-by on patch 1/3.
> - Link to v1:  
> https://patch.msgid.link/20261125-qcom-ipa-sc8180x-v1-0-48a889acbe6b@gmail.com

IPA maintainers PTAL
