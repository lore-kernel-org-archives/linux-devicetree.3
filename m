Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893471;
	b=PHtFBOTYVHQ+pT6tOGEQx/4WUKY57lpcHebItQFovv4aR5Kwp8Sqj0qwO2OfCVtucV3+
	 oWpNPFtOn+hA/s7r0vnf+VMmLjBly3Z1/KZfdDCjCXuuojvPH2fyhX3n0gjwsxWregwEY
	 YnEHXututlBirGh0p10dR8PZc9k9/tDz5E8iMoptfFRbM9nSxk8PAyi6rtGeI5Db99HY+
	 8/QnK4fdheCB1pWCtYMFWs/Dz2UdxvmRPF7M/QqUVPHqvtHyFId8Kknl2TqLJnwcIi8Nb
	 H3kQl4NauqQGk0HazvMyj0tumalYWGoGHegjn9SN8c45SEER5OXeJ2VWVUAltQYzn4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
	b=W2cUP3XRF904cxYoNgsahvAQIZwlfFSqH5oweIjI12dB5v5VTbGLzRW591yqqVp00udJ
	 fYslQnBBqpqEdQ1IC5YcnTGqmvQB7MGU8hEFyCBjvRMs/siyemADV0THiHph4WaCkRcZO
	 M84FjxwfFADchEopI3rXeJxL66MK3f5BxO70jJ7zmSgta+ZVdPzMDcm+S7HBrE3Qp4qA6
	 IxNqv2RQ3yjfqgm1ApGQdq7sxLaLOGsSCn93I7OwIpIXebT13K4Ayp3UzrNd0cuTHllMj
	 XKAkdpOZuKXcgOeKMga2asrRWEVwsXNv/5yymXrpIr/0NJtz9khx8IgcDDvTXG/mphA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Sq0qi0oB;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6203606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 22:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6203606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Sq0qi0oB
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so88494f8f.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893469; x=1798498269; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
        b=Sq0qi0oBWMGswCkxon00Uwp3JtY3lq7jxRinceWwKQwtozulQhXLlzpMm3YLb8s5bo
         Rfjbv0UZ0XvlvscNK/OibND5IDGOiE2Ghr2wEhRGZQL2G1KBlYPCZl8mpNLPLTg6SQos
         thwdHJMf82f41HIk2A+Ql38EKTAcMHFbwFAEXw8hVA3NfwRVl17EPSHTrYRy1jmsJmkF
         FqC3JShczEpDkKxpGl+fPcnTaBKIx6W2RqaFNS/rGiUAjeacFVVWHm/lIVf8uTGKCGBD
         dmoxawjGoFI35TvFBCCsnYGbloLcOUmlIniJCCCXrXJCSm4g5s9WfOhnQccMIbOG1VNg
         ARPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893469; x=1798498269;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
        b=vTCGEg/+sPuqenOglG58SUuaNE9C4lTtv+Ebq/sCvAQyplQ8z8V9xNQa+Gn5KXYhKD
         62b5808cJBMIX6Iu8nnHXzndcWjYAw2udyKUEK0Nhgl3Dm6/57DUYrrHoXKg1xG5AHYo
         Dbn1DhT/Cx5pYakVEzKr7XjSJSqUkHTiq4gZmp4gc5YKy4t/aAS1aa0AhJX4RnR9uJtj
         fMlsikPumvNaYrM7UgQEsL802U7wP/1ylHmYxO+1glhUPBVpcQjU3T42M49CbrU+heBD
         yZdsZH0uVIPQ2k0axwbM8tk/Jp08aF2AXFQBG7B1UXfXwTWUfl9BWzjmQeVOemXrhZ9B
         syLg==
X-Forwarded-Encrypted: i=1; AL+hErExriGUBKnILh4VYPWd6uJ9oTntjRXrwuJ3xc6Y4N6vFdLbUrWC8Rzh4+5e9dUe6bnCIwmDnPf5n3wM@vger.kernel.org
X-Gm-Message-State: AB4q+uHgw1/d5YA921jsRfpfoygKiaFgjOhiEdBCGTZ12GFuRAT1yHJs
	ExwfV91p+WX1lSDqSgJ6h2r55S4yv3jZpQZSSZCubNPPVi52/nSAGvxne2YFDQdEILw=
X-Gm-Gg: AZFdTZdvGFcU7c9Aun5BUiFh9cP0+/fUrSFwkIxcFD6Xs896DsO8qHYPrTdmLlvdN/V
	r/oirqicF20EDEJEbSjSvDgakkfWLC47YVUbVKbpir9JdOi2Gn0UFzlG/2giNqaHokqeMUy9VTS
	SxBESo7x4pvZMk0jOeh6DzPVji+gQ0Llvo1ExU6zWiPvHYruUhRalgsk0JseQIoo4FE2Aa61WLc
	XBmRgLdwvOMtAKBhGTnF8RxyHxWp+0N1bjcaHciHCfYjRaoD9IQKmU/uRv4N/vClxeouVgQx52W
	JEhGfhK6Ql+4BkOFfASUrGjwyJ19Ck449icaxDhKQeQNoEar67f4lZP46+dz1p3uYftw6oLM/lp
	OphC0UIdoDdMI5ugdSUS/WGfuoesi4Vh/5o+e+KAWHFuEszQLSQT+9F7isbLJEGttWYeBOc3om+
	TZH9/H8LgiOHLgHC3fbB6Oii0hUhV2e92U+2i3shiaDGbtIV9437iKm9Ah3Hm/3Gbu3S/MmGbFC
	/Ao/nzFsJp7oQ6gkrzC5LdDBwYxzPzkZ4zXsqG1kMdUlziC6L9mN199QUKgtzxAkn3dqzG4/MFL
	s6GP6k18bYPvhXvznIuOG2Iyxe0hIBDeYPZuUxg4ykRQlWmKPtiO5yA/DbnHbYtqeayt
X-Received: by 2002:a05:6000:2082:b0:4f0:1ec6:fdaa with SMTP id ffacd0b85a97d-4f01ec70058mr80034f8f.37.1797893468338;
        Mon, 21 Dec 2026 14:51:08 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:07 -0800 (PST)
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
Subject: Re: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.2224707241935657841.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=1047;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=zhe3StB91qXXDaPyqQDLg8HlQsNzV1Rb4/gkl5Uiapk=;
 b=O6Bq2iXoy3IKha5/PXmjVTUk0FCfk89SIZSw0BQdq7inJRDR1mK3AgHiG0UNx8gib/St85Fkw
 MDn+c7ISL7AC2NqZ+RP0RnxAJIWX+i+RX4lvsd9uEhT4nYRBNGxiZ9p
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=

> Describe the host BIOS SPI flash connected to the SPI1 controller, so
> the BMC can update the host firmware.
> 
> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
> ---
>  .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
>
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> index 8eae2b91feac..3cdb90ff999a 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> @@ -300,6 +300,25 @@ &sgpiom0 {
>  	status = "okay";
>  };
>  
> +&spi1 {
> +	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
> +		    <&pinctrl_qspi1_default>;

You're enabling QSPI but then only set the bus-width to dual SPI? Are they wired
to the BMC or not? If not, then drop this pinctrl set, set the bus-width to 4 or
explain why you can't use bus-width 4 if they're wired.

-- 
Tan Siewert <tan.siewert@9elements.com>
