Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647794;
	b=2yvktWhrxAeuP+0OpA3T1odFzAljzTLPes1pn7E9ruVlLMqEGLMaoTs2DCFlgAfjAGDU
	 ZrWNHfJDBmJkbIYkqAVgnkC1H8Y8bqSjTXzgNrOG+sAP9Z6coBXNi1EOX49xJ6PBZI4vo
	 23N2TDN+NZHjXoFj02wwvt+L09JHqOQEJk9YRMDz5rzJzrM4xOBjr5+znRc5ofXFX3xxk
	 A7gaVFCHrFWqC4ZAKBKP7eFF+oHHPOx8mb4/kh1YcIqlhhCtc+hM9RDnDd+1g3Q6Ab+Lu
	 D31aJco7asfeZXUDhoIacM9CTL8gygA+SIOvhEVHxdvKhCxcjSK8eDbmV3WDQzLVSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=c6NJkKOZSEfxrmtPUC3ouJwPmB0Y+i6DcC/NFIieD3M=;
	b=HCfN3XApxBbIyHaQvpeKVG3yJ9PKFEo6ovtUMiBe5F3VcwrEj9eJ5roXD4EGoBcbv24s
	 5M/yXbQxp93IAhXEij1msK5S1mixZ87OePAVBzptApA2Qn6EjQLPL0KBGcA0NDGNBzGnE
	 ukN2KBx1j3JOOw5XMQUa/TtEutOCBfydswdM4HtTg6r7LNWCy8ybEli1kcAPIKgjEJq9Y
	 RIddiio2CzARTU2S/tVUkQuYnq249DdoylCpVut3gwIr4r8u4LjiMQ4ZzFff1i3frJxjf
	 YMJ8Jstt3c/Txad6S5Zw5NVeq6BG3qFKBqPnItxQmx9mEWqSw5IWBFJ96WUfwJu4sNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="WlHa/vIr";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03432606A33F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03432606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=WlHa/vIr
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2494338f8f.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796647792; x=1797252592; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c6NJkKOZSEfxrmtPUC3ouJwPmB0Y+i6DcC/NFIieD3M=;
        b=WlHa/vIr5E9JQG3eHgyKVm3zuILt6svqCikHjgUUbozq0YlSKJ2EjlgAdEcxj4NNBn
         1u0F4dNVz6U0Dm9qzVvduilEc2XXq2jZIOTXRCDonS0YiaoGSIYHe3K/ksPJ1fenMZf2
         FvRXF5xqpzzFARmOLTPppgzLtiJfUSHw3VRG4WPtPBNpk6nzfZPapzf1h8JtZRcBNdoV
         AQ6PD/mfEJ1dkW0SmudALRmOb4JNpFIZELl8czW47jMEGa90vQEEUwrcNbbFDs5RVkSL
         fpM7zc8uOhR8TDxS39EYeaSy9lIlj8lZ5VCG8EZJlm0zFFWoxRSZDcM60TsprLZP+sAj
         pejw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647792; x=1797252592;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6NJkKOZSEfxrmtPUC3ouJwPmB0Y+i6DcC/NFIieD3M=;
        b=B+rj8zkaaqQdRdath2+tJvwcpf7JyhZEf/mcsEanZIXOhK1FKrdSlUnIWVc00XJ2lZ
         /WMPPwgiEm0o8l3e8x+XrVQdMNMcjYwcmvyKhoMnCKPstvUQFoVcoHBDALVZlWEZnXRs
         OV1AmOpPiTOwL879RJNOGdCgJ4jMshg6N9LOYHuHRUcDFQGLojylwrJwRwv0ahyTYPuU
         jUb+hddkjQVQtMY28H2rQkYqZjWUjhHCUQ9Nw6s5baEGbcH8GPc9wj6tbnwgVzkke4F9
         WI4CUknbF5M9f0n9nsR3cRhOCZiW8VKsIVs1/MSHeJZx3An7DT3Ziv210i9JPDUuz278
         vPlQ==
X-Gm-Message-State: AB4q+uEuu4RDv1qR2FqoCYT6hnwwyO0LXGr/b7XH8wi/WQ1c3dhcWC6e
	uAPcHN33inTvNEdf3iFMgRkYXvFiKp76fqiMvDMfKDKmkyPdZN7HldSxxaKRspzTjvbltI1V9D6
	6BkZ9dGjt
X-Gm-Gg: AZFdTZdOlYNkkgQya83BnuJOJV1oHcGmkyKZ0TftRA7WN+sjwDQxGiqN47nl/aJTxJs
	0KspHiuizkwwF6ZaRHhA1koiB7fzd1ETFyOSfobyTDsKX8yHyg3Fm27m97LmYL6x7dxVnZP3dQw
	x7Ka2DmBjwrd+UGBKEmPwVacFa5AMnIibvsx9u1FKP9EshdOctDkIjyvtssb/Hlt3Nas/4lVM8D
	qHIPTfPRn/jvbey8ORC0HRGKMjQz9M8jSPyVOFfMW4GlZQkw2bxWlzCfnzA2mly/YPxxJfzxWHO
	d22++l8Cr4aoGXiUPiufltTEg3MTSgAk7BWHN3dt/BUhZHgP6hVUNKarEqoEeJ5UdJl/cpWefOA
	Z53EoHoiA8FHEuSQXxOFMiwYrqM70GyC3FsHmYGDaSUsmdPSNx/zOCG4UDzUXpfPjrZHHDYT4CI
	5q8h059QCsfJMV3QHM14DVX9dN7CiwmVmu6idENiEa8dr3aO4b0InpfT/xDSLSc9cWuQnXJx0n3
	NlxNXq9mDQdVZKzS0KsG1R/1BGOPM5LBYmURXK++D5XaOcu+F2DOZCKxqP8Vldc/5+jlICi87dG
	YwfprR8JPyrUPszrf8iGLwAtcBhFV2K3eQ==
X-Received: by 2002:a05:6000:1863:b0:4d7:a608:3795 with SMTP id ffacd0b85a97d-4d7a60838bcmr10018544f8f.23.1796647792172;
        Mon, 07 Dec 2026 04:49:52 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e29b89dsm26325011f8f.8.2026.12.07.04.49.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:51 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 13:49:50 +0100
Message-Id: <DNEIHKT74LT3.10T1H68EWRUMV@9elements.com>
To: <sashiko-reviews@lists.linux.dev>
Cc: <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH net-next 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
 <20261205-umac-v1-3-0796aa6e51c7@9elements.com>
 <sashiko-outbox-252978@kernel.org>
In-Reply-To: <sashiko-outbox-252978@kernel.org>

On Sun Dec 6, 2026 at 11:52 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: net: define shared use-ncsi locally instead of
>   common schema
> --
>
> commit 64ca7fbf8bf4b9236398ebe24531e0386f1fbffd
> Author: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>
> dt-bindings: net: add HPE GXP UMAC Ethernet controller
>
> This commit adds the devicetree binding schema for the HPE GXP UMAC
> Ethernet controller and its MDIO bus, supporting both external SGMII
> PHY and NC-SI configurations.
>
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 0000000000000..9cde099faaea9
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> @@ -0,0 +1,156 @@
>
> [ ... ]
>
>> +  use-ncsi:
>> +    type: boolean
>> +    description:
>> +      Whether the device should use NCSI. Only one of the MACs can
>> +      support NCSI, and it requires a physical connection on the
>> +      board to be present. This property being set implies that the
>> +      physical connection is present and should be used.
>
> [Severity: Low]
> Should use-ncsi be moved to ethernet-controller.yaml instead of being
> defined locally here?
It could, I would like to see what the maintainers thoughts are about
it though.
>
> Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml already
> defines the same generic boolean use-ncsi property and also references
> ethernet-controller.yaml.
>
> Promoting it to ethernet-controller.yaml, like commit db2d2de1c2a8
> ("dt-bindings: net: move ptp-timer property to ethernet-controller.yaml")=
,
> avoids duplicating a shared property across individual bindings and lets
> this schema keep only its device-specific description.
