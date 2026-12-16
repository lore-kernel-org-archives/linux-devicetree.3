Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424663;
	b=rzb4bBgG1Y3HYyrEANL3AowJBzmkHw/hNS6v8U6a26c15cNVMWIq8J9l4wzgXTxSCYM1
	 hyojDPKKdLtLa0sjQSex7tNuihWlDwAb8TNxbDMlG/Rh5dwMNRiTUmEdhBMsD+jOPBQrs
	 lg6izYOuoQvNL96o6FhZhwtyHVSdM5AwrOeQG1lzRyMHG8eNY4BK4+mMvOPdUI2CV3GKW
	 PIIRoHccMN3R13fZqVRmupqqyhwisgUQxP9pRQM5UgcKDx0QYt8lcgWInKcOrztXXl7UP
	 QGilrrDjHHjkKQSrOzDfKsAt2RzMuRCzH0uMn9syA6qFdxI3VsO561weIxeIn0co//Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=SjGVfGQMuW/nj8J5R2jnex5MJHHmgzgx94+KenWELW8=;
	b=g47Es2SB68WUWgpZ6a1S98om9mDdartaAQs0tT4UBpxLr7E63T37jhowHQdd/2jtgaxV
	 4eU2/l8ooJUH7vEWClnCmqCuNo7+xOlCLUQy+/XX457o9MR78KRRM0zvampgIvs5nE1oL
	 BNVqkV1bFfb49wLHlL5suystXxzuYUQdvedVEt5a5iLc9vzbOvqm8qA9I0lqevsykoOhr
	 UzfROWkGwI3DmZ2qCEqVZUHgIkDBeULULallsGJNFJY3yHdZwvQ50k33nJvYtbczev3pE
	 m5ZWo/l8rmjUHYckhaCyBpx3kGSszBtqtVqoVx59X1qzg6Y5YKKCbWKAaC0EumGZtKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zJks+HrW;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92A3606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92A3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zJks+HrW
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2405323a12.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797424661; x=1798029461; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SjGVfGQMuW/nj8J5R2jnex5MJHHmgzgx94+KenWELW8=;
        b=zJks+HrWebWpRZjY9yTqi/55n3T9pOGQNDg3fR5yWg0bJzyF987OOce6kT0AcorFl4
         5o8CM4LXcWV0/Vhvc9XAQXB8Yks9NKHg+p3WndgwO7oCvl+QUlXWu04a1V8fExg/Ryrp
         /3Ohbj0Z74THey9M0oXepu8U1smhABk0SYJBGFNyZJ1FGgxWRSQtswJ4qzK5/hvIZbr1
         jVpGXuJ+f6GEAPsSMrAUisY1emFSTg2XNHW70/eUZlG1M7Gk8ehsGkjEVIUnq9BWdevB
         KaUHo+0Z1oGtG5lYOZNyuG3JXyoBAVW4dF0vjg6E2XMHFw7smm+RiXgCDIlb2dusPFpY
         vH5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424661; x=1798029461;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SjGVfGQMuW/nj8J5R2jnex5MJHHmgzgx94+KenWELW8=;
        b=XDt9PC/Px1Y4QBd+ATIwBFJkH/h9i9Knrev39LAQEVY7Hh7KKJUePUBDFoXLyzBrAh
         x9D0RJ5yOGlHp/jVhKvnF7qdoHGkql1M6fmoNbPkSRvDaAaFM5GQO3MDo7Zm4FKXp5hq
         xp4lNnv0PajfH6Emr0miGzH7QcW1YAvfXEEdvN3ApjwAa+B04hgdNJfJIfKUxvSit7r2
         1CGlIYEm5CJTGO3q977SnQLPbjpEgJspw1RC5pznvAJ6hyPEEE5O6ieSXTj2bwfATPDN
         OXHkiHaVS/G/gszSQLmXB3OLGp428iTsaB51aqTN5Rv8EGfnYRmPr6KBjepI/ac5AjkR
         4qjg==
X-Forwarded-Encrypted: i=1; AL+hErGZtBry939N32he+SmOE5SG6FJswlEAI/IDqB1HS0524hXWg44BbQi2g1wPx3IvAX7qyF0bNsgV4Vby@vger.kernel.org
X-Gm-Message-State: AB4q+uEtCTzu+DcSNCOcbFHpjle3po8zg8N0jQlu9P8B2Cn0pwOYbsvH
	43h2y8eRHh9Go/oGH4N5P6ie6vdepmWbgjhghX+5tlGH9IML9datvU9ahDyyKRtqk1E=
X-Gm-Gg: AZFdTZexf8N5YBgMCY7hMcl1Xmxu0KfVic30S2JzWHH6EY61JQB0bjVA0TmOeTEUJrp
	80Huvcfscd8aaTIV8hK2c/ef3wHvPOETmVflaqa0FHKYlbl8RFy+jYKbDEMPthdsTpnOuBmIMlP
	KXT+k1Fpe2iKfMtAETtD8cePgiEeuH48VRmP0kD9dd8L+Ue4PRX4kiK8NLgGQeC7Zz+yjZwGzpI
	0Sje9nTUNajDfs/ANg3iraOEOrOoc8xeiarsDkBuua0t0OiSj4kz5CDJOKO2UBoRkUpv2RUX3kK
	C5w9Aok3b+W54RErO9IM1slrI0qTpXPnDsN4h1HzXV4R4WdNQYBZL7kuV6KuZfXI6eStYEDdYB5
	8UcB43AnKn3O/RvEfwQQnF1V6OIvWFg+z9e7FsDeipH/ScO2a1Ej4pcwFApLm/Piklwffcbwoyj
	wmX5RogGSQtuc3rRDYZNuOKLpCtJzQIT1UbRb3e2IkfeKoXB1CkMdiv21KzmEz8qo6Np8QOwkxM
	ttaPFDwk6KnQnlDXa5V0cy2cmIIQdUhDxlW1Yf4rRATVn30wyxr427y61O5KNafqoWovfxanEP9
	BjLFuCaNa6tFtws208lrkzeTva8MF7iMMUBjL7qRifWBGNjx02HaTyhgXJ96zAi1MhiSOPc41nF
	gzk018mRfwyFBTmedo3Y=
X-Received: by 2002:a05:6402:c50b:20b0:6bb:a807:c915 with SMTP id 4fb4d7f45d1cf-6ca76518842mr111700a12.9.1797424660945;
        Wed, 16 Dec 2026 04:37:40 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm1773053a12.29.2026.12.16.04.37.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:37:40 -0800 (PST)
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
Date: Wed, 16 Dec 2026 13:37:39 +0100
Message-Id: <DNM5V5CI7I18.8OEMS240JX6P@fairphone.com>
To: "Konrad Dybcio" <konradybcio@kernel.org>, "Lee Jones" <lee@kernel.org>,
 "Pavel Machek" <pavel@kernel.org>, "Griffin Kroah-Hartman"
 <griffin@kroah.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Fenglin Wu"
 <quic_fenglinw@quicinc.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Abel Vesa" <abelvesa@kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-leds@vger.kernel.org>,
 <devicetree@vger.kernel.org>, "Konrad Dybcio"
 <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH 1/3] dt-bindings: leds: qcom,spmi-flash-led: add PMI632
From: "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
 <20261202-topic-pmi632_flash-v1-1-b4a092729377@oss.qualcomm.com>
In-Reply-To: <20261202-topic-pmi632_flash-v1-1-b4a092729377@oss.qualcomm.com>

On Wed Dec 2, 2026 at 6:00 PM CET, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> The PMI632 flash block is a two-channel variant of the PMI8998 layout.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
> NOTE: there seems to be some connection to the charger in downstream,
> seemingly throttling both the charger and the flash under high load.
> Implementing this may impact bindings in the future, but doesn't seem
> necessary for the immediate functioning of the hw.

Hm, I'm not sure if it's a great idea to have this without these charger
bits...=20

Quoting downstream commit 103b127bfb9bde7e65e3bf49e439d88eeec36822

> On certain PMICs, Flash has a requirement to limit VBUS at 5V when it
> is active. This is to prevent the VIN_FLASH from seeing a high input
> voltage. Add support for this by forcing VBUS to 5V when there is a
> notification from flash driver based on flash_active power-supply
> property.

So when charger is active at > 5V, then the flash could easily get
overvolted? That's my understanding at least...

Regards
Luca

> ---
>  Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.y=
aml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> index 3bfa24ff58cd..fe72588e0d24 100644
> --- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> +++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> @@ -30,6 +30,7 @@ properties:
>            - qcom,pm8350c-flash-led
>            - qcom,pm8550-flash-led
>            - qcom,pmh0101-flash-led
> +          - qcom,pmi632-flash-led
>            - qcom,pmi8998-flash-led
>        - const: qcom,spmi-flash-led
> =20


