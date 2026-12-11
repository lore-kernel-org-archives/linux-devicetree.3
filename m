Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970715;
	b=bdMhXiD3GPLEBVw9kV9miFuqodsOPWd5YKPNcOtK15Sm8ylispApLSFeJw27FJ06wSz1
	 Zs78h+H2Q0FLz6voN+8+IOw+fo103lHOMJdLqVJYFJfPX1aXc2FLjBhaGiN60HcV0uKf5
	 x7qI3QOdpmwNA1Z2H6jqCaDwP4aH0Pi0lM9PSaQ0hmqxp35yLA5I7iPJcVyVyd01O72av
	 jw1WOCmWkgyMfrVsHi9PVnlr542nrBu+Pnh4GMiUErh+9MJtXrCo8WjZ0kc/imvrZxIj3
	 c4zxb4ouLNd7W1aWJ5IuTqsG82iAiMl7ULGM1V2QxwcfhONJFsp9udvRX0EVt8yx2tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HvwAj707QdKQuz105VlvqRMMQtyQk1QasNquRpFD9Fw=;
	b=I+lc7fawUqEj6CWQJt7H+upLQ53IzEJ6gaYdwTw8sKmLC5yGV6y41+mYV4EXGyTMOHie
	 wd3+zFn0cWn2dA+b0tDEFd031selFx6uTvaXICknF4cIc9LtqVfJsRpgSLPsZz+1RREcn
	 s92YqTUjYN6E5dSVAUYcHtnlidJqoG27pLo9kczCDxdyKxuVGUff3VCyy0vCaZme84B9w
	 QkWrSQedeUfcJZOKzb5f1pUkJvvNjoaN9yLlDdaigE5C/rfnuRV8hxCb3LtfBQJ/Hyf9i
	 j1cdhhMQUonhE2c8AgpJKZyfF/gpib5j3XFO1mmXLzlYeyh5wIEN2ePUQzl4Rmgd9DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or7MaSFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388A8606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or7MaSFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C38E1F0093B;
	Fri, 11 Dec 2026 06:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970714;
	bh=HvwAj707QdKQuz105VlvqRMMQtyQk1QasNquRpFD9Fw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=or7MaSFvICXAs4YdIoHrn0+llhDueuTrT0JWTC5G4qQdvAzXS58k1lqGZYzSIjVCY
	 zuqS3dX040QLPQl0AHYbRDfxskdWpqJE/GXQ99Op5KAHr6Z1/ZqW3jmkH9lUBzc0JE
	 QSZkwq94I6/Hj45zptNKQGOMgHEmXSQKW5uUaiuiyyg1lgNDjApUUoD0GwXCx8DMkJ
	 ZqqncNybFggv39hI59OGaNwYyyvsIBVOPAQptSv4uyw327xPTjR28DOwhl3pR3ttCZ
	 +u/DiIrXXqteywQdmWByXyyt56w3gE674As/qBvRQEGubauX/KTSB5su/kPdP4jQGC
	 bwxsiP66RGADA==
Message-ID: <sashiko-outbox-262686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: remoteproc: qcom,adsp: Add MSM8937
 ADSP compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-msm8937-adsp-v1-1-769130a489df@proton.me>
References: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
 <20261211-msm8937-adsp-v1-1-769130a489df@proton.me>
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
Date: Fri, 11 Dec 2026 06:31:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: remoteproc: qcom,adsp: missing fallback compatible
  for MSM8937
--

commit 4c185bd09d38ad3fd0ad5619aa4be7e8a52aae68
Author: Devon Openheim <devopenm@proton.me>

dt-bindings: remoteproc: qcom,adsp: Add MSM8937 ADSP compatible

This commit adds the qcom,msm8937-adsp-pil compatible string to the
Qualcomm ADSP remoteproc binding and includes it in the CX power-domain
and no-QMP conditionals.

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
Should qcom,msm8937-adsp-pil be defined with a fallback compatible (such
as qcom,msm8953-adsp-pil or qcom,msm8996-adsp-pil) instead of as a
standalone compatible?

Both this commit and commit "remoteproc: qcom_q6v5_pas: Add MSM8937 ADSP
compatible" treat the MSM8937 ADSP as identical in binding requirements
and driver data (msm8996_adsp_resource) to MSM8953 and MSM8996.

Adding it as a standalone compatible prevents existing kernels from
probing the MSM8937 ADSP without a new driver match entry, and locks in a
single-string DT ABI that cannot be tightened to a fallback pair later
without breaking existing DTBs.

Using a fallback pair under a oneOf items block would also avoid
duplicating qcom,msm8937-adsp-pil in both allOf conditionals (which
already use contains: enum:).  If hardware or firmware differences prevent
a fallback, the commit message should explain why.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-msm8937-ad=
sp-v1-0-769130a489df@proton.me?part=3D1
