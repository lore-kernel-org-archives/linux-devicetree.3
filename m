Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962974;
	b=XnU0vqVRLO/zsZdXT56YN6psLNYcvrFsGavuAOLz36gbOvOY5XYR4Mj6eqP5iEGpQoWQ
	 1FxwtpG3yL7rrZtU4eKvJWLqPSKjV449GUxghWB/pkQtm1kXIOrqb9XLYEx5GVaJ8fybL
	 oB+K6WQck19Q/8flJvEo9p+mFFqvmkw5SznVquSn8zzPgTSgwOZNc+UgPCqro88gQzCLE
	 bhQDYc3AADbUAF+OiXBgqtUqnc6dNDjHIIV1gozskCowIVMM92oXRa7TJuIg+r84TTzWi
	 lNbJxZmize/58KdqkK42tudufuYJ1wqCy1jnhNMwL7HASkgfE2baDsPIJDjbWzzwBQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962974;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uZd7QE420YNOt615DOu0b0F7pLTQx+vuSWqE02NQPNc=;
	b=BNIwGnv49Wmj6KfEfoGmw/joIEX5zZ03yYj4bhQcd7f3XlLush+6esqY5uqd8yhqdpD6
	 ItLRgR8gtxIwt/4TraCHD9t53tvBt3ooIpPM5hDfuX5KkAS3fy7Enh8S+ITGKVGl1o1GW
	 jc2Z1QbXD4hA5X1LeeUyUj2YFOdig4grVlfHgMIYSx1iCgSjtwXFBQ3vH5XP42iM+xlSu
	 4+7T7zW3/3hzWzvVBCDtMJQcMBe6VXhKzTtpYXrBH4VEWafyMYyOEvJiqCg3rVdczW3Jo
	 x/bpiepxU2xtCtau5QkQcpVUmHue4+hFMotoQvDoCC6wd6IN52TyD8TcnGmGVacCSBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWUd9aW5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E770B606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWUd9aW5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6691F0092B;
	Fri, 11 Dec 2026 04:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962973;
	bh=uZd7QE420YNOt615DOu0b0F7pLTQx+vuSWqE02NQPNc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWUd9aW5KjHssDrddhzx0vqQ2xKSF/OacPY5B02/fRyqrEpPg2SzPA5YWXOeWPWI4
	 55MT+jOAyqNb/M+ZuWFB9ZY4UdpIgiaueUzLN1Jl2DJzPqKhAtcszLlXL50cTh+QD0
	 3i7QzXHCznutnbONpMaP00oQX4G+eQ0VtyBXZGLmnSAzymbdxSzB/TRa9BTM3EBLka
	 Fu6Nze6yOBJeMABJHn7hIjUi7qh91JxdSztIvjvkky+t5fdo4AGhqehrYBLRxjtt7z
	 xlMc+f01b60p11Q050WqMzdZ+qdVE0tMWqyHp5PXT2SuCCv+GkmLLqHHfXuTDSRZBk
	 UiZfhuyydKZNw==
Message-ID: <sashiko-outbox-262569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: chemical: Add aosong acd10
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhilesh Patil" <akhilesh.patil@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <aacf4b0bcbf9aa91dc6b7348dead329503052c6b.1796958812.git.akhilesh.patil@linux.dev>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <aacf4b0bcbf9aa91dc6b7348dead329503052c6b.1796958812.git.akhilesh.patil@linux.dev>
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
Date: Fri, 11 Dec 2026 04:22:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MAINTAINERS: AOSONG ACD10 entry is placed out of alphabetical
  order
--

commit 9d514bb219053c8edc42fbfb16ddaf333a9b0976
Author: Akhilesh Patil <akhilesh.patil@linux.dev>

dt-bindings: iio: chemical: Add aosong acd10

This commit adds the Device Tree binding schema for the Aosong ACD10 CO2
sensor and adds a corresponding entry to MAINTAINERS.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3ee846e37066d..0677017bcaf5a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4087,6 +4087,12 @@ S:	Supported
>  W:	http://www.akm.com/
>  F:	drivers/iio/magnetometer/ak8974.c
> =20
> +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> +L:	linux-iio@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> +
>  AOSONG AGS02MA TVOC SENSOR DRIVER
>  M:	Anshul Dalal <anshulusr@gmail.com>
>  L:	linux-iio@vger.kernel.org

[Severity: Low]
Should this entry be placed in alphabetical order instead of under the
Asahi Kasei section?

Although the existing Aosong entries nearby are already misfiled here,
MAINTAINERS requires new sections to be kept in alphabetical order for
scripts/parse-maintainers.pl --order.  Alphabetically, this entry belongs
between the AOA (Apple Onboard Audio) and Apex Embedded Systems entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796958811.gi=
t.akhilesh.patil@linux.dev?part=3D1
