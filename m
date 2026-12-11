Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999768;
	b=GXf7dklNEVK3qI+LXBLsM2qpJS3AxXfel4J+Szci0apPSV93h6fOe2UGPSwNXLTrO81j
	 2GA4TWrnbIs+Fk0GM00AmqJbhl6eO93/hCyScTjKqhekWZpUM20ehqX6gf+KqjeBlrTbP
	 Ku14pSHZd2y+WF3Tjw2MKSIrvUWFHclhz1Qk5g22qWvigDldO4NL4I8feFpuJXLfXT84d
	 GakOcDSU+q0yDg7ZtL9DJFrXkuzKEZQ0ERPlyA5AVXGlIuq2KkUH8OIVubeJ8l1EKTX9D
	 TQlGsJY8CITRNt7FQPGAYHl42FIlqW2bPIElUL7s2U/MNYqVCGztxALVPJuTdtZqrBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SL8+1rWVlAAgFf3Ijv/7KtI+1411zPaoBioyGQan7H4=;
	b=w/g9CLFvyMisAe0F/D/laueiC2BWvm+qDUGe4R57egJX2P76nX8+OSi5HDIuNwFVC0Q1
	 C2ZZ+wsmzyQgaR0xK+0wirQsYL0Dr3J9LmDajF4q9V+ttwmJZPrY7bic28DD2SeEZPUpi
	 Dmvv6M2inANHoKenoPDiM2HSeHWRVnapq38FQ7xLzv/Tj5KgaJUTW6jHK7VdCw213wkwm
	 1tcbopqcQ77BFHByVfXmowklnjyx6rRH/i2UdnVqfLiey1txohDR5T0bITl5ghoE2eKHy
	 VWCNyMYuOB7DlqJ3OB2HBghKjGK8t+btVOFM0U6+IgAqPQqW1JRO7tWfctKD0zo50bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmCfmKje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A7B606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmCfmKje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E837B1F01562;
	Fri, 11 Dec 2026 14:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999768;
	bh=SL8+1rWVlAAgFf3Ijv/7KtI+1411zPaoBioyGQan7H4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bmCfmKjegJRHa1SbFxFTHF+1vq/JahhSgiXTJEpzK28+l/1d6gKNGth/0GzLVdaYc
	 QsRGDTFqsU24e6RTLxAWBoMHMOZzigzyA0RCIuD4+nCthCWAw5Yv26DF4QdYmXmjA8
	 kSGZ+ObqztG34CGgrEC2KAbcBdjxM8DPZGNFcrfG7WPNGZ0RN+NHgM2wSPFiz8sYFW
	 KqlpfhSa1QjTISXz2y5ZIblh6o8YkmGPY7pwUij+nSC6OIFM2+pJmXKVy/SfeGSCW/
	 cnOlUjay6pls3HXz/pL5dVjDFecrNK7C0CaHaa0SrtNobmWzlzWGzx85fhXX1oeJHX
	 08+22WSgE3JaA==
Message-ID: <sashiko-outbox-263703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: interconnect: qcom,bwmon: document the
 Seca CPU BWMON
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com>
References: <20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 14:36:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: qcom,seca-cpu-bwmon inserted out of alphabetical
  order
--

commit fd41ba4eb1cfff20206964b7a15f0c9cd3467b77
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

dt-bindings: interconnect: qcom,bwmon: document the Seca CPU BWMON

This commit adds the qcom,seca-cpu-bwmon compatible string to the
qcom,msm8998-bwmon Device Tree binding schema.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-=
bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bw=
mon.yaml
> index 0f7f512fd66de..7b1409828039b 100644
> --- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.y=
aml
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.y=
aml
> @@ -38,6 +38,7 @@ properties:
>                - qcom,sc7180-cpu-bwmon
>                - qcom,sc7280-cpu-bwmon
>                - qcom,sc8280xp-cpu-bwmon
> +              - qcom,seca-cpu-bwmon
>                - qcom,sdm845-cpu-bwmon
>                - qcom,sm6115-cpu-bwmon
>                - qcom,sm6350-llcc-bwmon

[Severity: Low]
Should qcom,seca-cpu-bwmon go after qcom,sdm845-cpu-bwmon?  The rest of
this compatible enum list is kept in alphabetical order, so placing it
between qcom,sdm845-cpu-bwmon and qcom,sm6115-cpu-bwmon keeps the list
sorted and avoids unnecessary merge conflicts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-seca-bwmon=
-v1-1-e9e55c837148@oss.qualcomm.com?part=3D1
