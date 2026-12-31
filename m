Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710485;
	b=RECpqDO0C+hAdxcX3OilOHFnMai64mMZCrOaMX4VjvNkXp6dWPxewgeYk0s1ue9EhDGT
	 /VX3XMyDIilukIZ151nEbiU9hqjDQgqVJoPLVO+7E8uYPP7r1FHWiYfuZ/fn1sXW3f9E5
	 780wQoLKmwMk5vYdNaujo7VMtqW1C6pnUSSD1Vj2sTDKrhDqAqDi4N2s9cYRjknHQ4ddf
	 y4YIt5TVDdAJtTFAemyCvxqN0NaI+Y0BJw83UMW4nY14FMgjU3KVjPatEXwhSqmcFQWwk
	 eLgJaP0eLA5aMTJ+b5pJxzqsZVrKNOc0UYXaKWgS0zH2PtgacJcM5dOQONlbDkK/Iqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710485;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D9PAXyxQ4Krr2quud7cOwIHTS4egHy2uQDektvfglyI=;
	b=O2X3Ew+Rx8T+GrnDCS22HoA/KwLqVps8xl6AVY1iSmmi1Vlp/3ggWfiETDX6cATFyFVn
	 vqIA6dBBBWWALJHzU9zHHShxRDEPcSEm/I//BLIoaw28WI0j+nK2s60U/PVrs6UbrOtgb
	 xkhqHUZg3KWSeVC0Ey+9qhAwFSzErh4P9qji4C6vuUYMkLqo/veLqrZ/wpf675mSbgF/m
	 Ki1Do3NvTcL1UhmooZ+gHQjNrQvnBv+Qyj+WVC26kDjzSyWKk1i6dO0+qV4IXcSjMI3fk
	 a9UQts28t58MRepBQ9WUVjEXe4jbT0gKMhqfkJTYU9iJNW1ql70c2JtYLHaursGcrQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAMxvjs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAB9606A684;
	Thu, 31 Dec 2026 09:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAMxvjs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6184B1F000DD;
	Thu, 31 Dec 2026 09:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710484;
	bh=D9PAXyxQ4Krr2quud7cOwIHTS4egHy2uQDektvfglyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RAMxvjs3fXyv+7yAPalGjG2p9Jop5gw79zoudAuxoU/uDFs5JqC/ep/rZYKoOPsax
	 w2/Z7iL7XVVRREA97FiaXjeRvA9HN7xMGtoQcqPB4McX0rb4GVk9QBPz+eIkqF+dW9
	 VnrHlxTZRLEPHTebuzISieCFsS+AgMXONPh6eYGmQIhpT68uI+gojkhipVa0Z98UQi
	 JGUA7uGDUCJwpjXjcB4+ESP8tO0yFkoOhFo3HFmhmPNfUDk9aoP3+MkAsELbjIIjFA
	 rw24caZdp6XSrrHr9NvEL+6n1biMNR+xwe6yHJ5F6Gxs50ipbP45ggXnKYf79ubjXB
	 z2AIZrJpH4WXQ==
Message-ID: <sashiko-outbox-293810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/10] dt-bindings: iio: adc: Add support for QCOM
 PMIC5 Gen4 ADC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-pmic5_gen4_adc-v3-9-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
 <20261231-pmic5_gen4_adc-v3-9-e0a9dd66e52a@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:48:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: adc: decimation default 1360 conflicts with
  Gen4 340
--

commit fcf26d98125c69f2f52e6b45114cf43873428cbc
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

dt-bindings: iio: adc: Add support for QCOM PMIC5 Gen4 ADC

This commit adds the qcom,spmi-adc5-gen4 compatible string, the
qcom,adc5-gen3 channel property, and per-compatible constraints to the
Qualcomm SPMI PMIC ADC5 Gen3 binding.

> diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen=
3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
> index baa1e5d76e1f8..cb161a234a544 100644
> --- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml

[ ... ]

> @@ -92,6 +97,38 @@ patternProperties:

[ ... ]

> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,spmi-adc5-gen4
> +
> +    then:
> +      patternProperties:
> +        "^channel@[0-9a-f]+$":
> +          properties:
> +            qcom,adc5-gen4: false

[Severity: Low]
Should the unconditional default of 1360 on qcom,decimation be updated
now that qcom,spmi-adc5-gen4 is supported?

In drivers/iio/adc/qcom-spmi-adc5-gen3.c, adc5_gen4_data_pmic uses 340
as its default decimation when qcom,decimation is omitted in
adc5_gen3_get_fw_channel_data().  That conflicts with the schema's
default of 1360 and can mislead DTS authors about channel filtering.

Dropping the unconditional default or documenting the per-generation
defaults (1360 for Gen3, 340 for Gen4) would keep the binding in sync
with the driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-pmic5_gen4=
_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com?part=3D9
