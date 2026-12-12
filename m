Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059697;
	b=UYxLby8MPWh+JFYn8n3B33NgDeF7BujPFAWFECp5R2fPNdr2XNKcgVHNcrZCPajNJdem
	 Hb4lM4I5oYK4Fuji+tLmakqWoMMpsdrR5iP1ktUEM3skPp/+u1z1ZpfLdVSODJVrOxABT
	 scAAeyeIOdE+2wlIkXd6SzG2u21wdRcT4CjCk/XRndSerVhbjABovN/vpcE5wBAeJNRcb
	 c5znknGu+fOLfa5HOqggoXLXE6aHmRYJzQ+Jd2vNpDI+Kpvew8Drd3N5ASrnhdMUriLRR
	 RjrWebEI7pJQTjHB4yiR/sI4dIauCubZj7pMVBwghKNCiKKZLjuAVb325B0yvPfxocA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KL4qCBUQ68LWzEcqTNwdYamk5O4yDQ+YoqPrYHoRSAg=;
	b=Ck1AEUOsfrUBa5GJ3rT4NQnGHz69lNdKcWjsxi2pIY5qTpvCZuLVdBgVrkhiEE8XnaSM
	 WTyXcmunVmp81e6Ncw2nbb/umI0SNb21xaokQgFIvtlIsIX3DFdBg68TC96OLBjK4GN3k
	 XP7hJLw65Qjx+aTB9M7r3U1L7y+ZOoqsRyjE7fLxuWb8d6fzcSjYJceJ1hpYvzQfYGygd
	 /6zGIJL53vNq6mimSd5pk8ce1jvnYYYsIlNspQwAPcxfSfNxmvC6m0Ib2smmuKmx0iQyG
	 gOWXKqfYhjLnjDGZtspkE1WwfiocRNaRh6A+e5gN7/ZvLcULE+U7cWzkluWQLn3h+PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZuTORvt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE06606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZuTORvt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BBCA1F00936;
	Sat, 12 Dec 2026 07:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059697;
	bh=KL4qCBUQ68LWzEcqTNwdYamk5O4yDQ+YoqPrYHoRSAg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZuTORvt0ZoS7kbte4QsusSMUIgPKM72A1yiomiMMWclnA0A8pPmSffyZ0Kh1Y/02
	 W9dSaB6PA0sQhZ3A9lFnntNekzCPKFHWuB03FP+SZRGumgSF5XI06QdqKWUBuwUy5W
	 2iRsKCS4vUSeVTmq7gUmhUcd5rgoM2kOSuqQ4HAi22h5N0V8V1HPoV5yx1PCmoXSM8
	 fx5iCoFdZ2tpBi4O70DeHjGyrQhXF4zt69NuYipAcyYJOWIRI8k+SG70xOkGapOfh3
	 bANWgxsSpd0i+YT2PnFGuld7VBhoFMS73vFDinc1opFGivRHWamSfTWcrwlC8gi/4I
	 t/xF0CP8fHBPA==
Message-ID: <sashiko-outbox-265155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: remoteproc: qcom,adsp: Add MSM8937
 ADSP compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-msm8937-adsp-v2-1-ea68e838b441@proton.me>
References: <20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me>
 <20261212-msm8937-adsp-v2-1-ea68e838b441@proton.me>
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
Date: Sat, 12 Dec 2026 07:14:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: remoteproc: qcom,adsp: missing fallback compatible
  for MSM8937
--

commit 8132e4d353ae6b1c99183b2bed315d497ea90124
Author: Devon Openheim <devopenm@proton.me>

dt-bindings: remoteproc: qcom,adsp: Add MSM8937 ADSP compatible

This commit adds the qcom,msm8937-adsp-pil compatible string to the
Qualcomm ADSP remoteproc binding, including it in the CX power-domains
and qcom,qmp conditionals.

> diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml =
b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
> index 7e8ecae8e6cb6..813f926bc5e0a 100644
> --- a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
> +++ b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
> @@ -17,6 +17,7 @@ properties:
>    compatible:
>      enum:
>        - qcom,msm8226-adsp-pil
> +      - qcom,msm8937-adsp-pil
>        - qcom,msm8953-adsp-pil
>        - qcom,msm8974-adsp-pil
>        - qcom,msm8996-adsp-pil

[Severity: Low]
Should qcom,msm8937-adsp-pil use an existing compatible such as
qcom,msm8953-adsp-pil or qcom,msm8996-adsp-pil as a fallback instead of
being added as a standalone compatible?

In commit "remoteproc: qcom_q6v5_pas: Add MSM8937 ADSP compatible",
qcom,msm8937-adsp-pil maps to the same msm8996_adsp_resource data
shared by the other MSM8xxx ADSP PIL compatibles, with no
compatible-specific handling.

Both allOf conditionals in this schema already match via contains:
enum:.  A fallback pair under oneOf would satisfy them automatically,
avoid adding another of_device_id entry in qcom_q6v5_pas.c, and allow
older kernels to probe MSM8937 ADSP.

If a hardware or firmware difference prevents using a fallback,
Documentation/devicetree/bindings/writing-bindings.rst asks that the
commit message explain why, since switching to a fallback pair later is
a breaking DT ABI change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-msm8937-ad=
sp-v2-0-ea68e838b441@proton.me?part=3D1
