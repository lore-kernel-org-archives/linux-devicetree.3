Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240250;
	b=QJHrcuErM28iuQnNa49qOxtmDLfn9rtgez2WKHpQCfpvllFz0IPlVyt7ibO1WpN4mWWQ
	 QH+zFm8u7PX907/ZwzNavha2g2dic8s1CiViAwo2i+BZZAb9odwsNUEmhsrkvmCIeLdRx
	 S7Cjt8mDn9O1QGf8kBCP+gapsPb6q3mL+fTNYlVjzmq5vFVvff4HZb50JDTnM52+jA5YQ
	 44i+ohTR/FpIwEauJ68xCDeGGEp2ViS+CHZ+f/XFLn19G9aPkyyvjP+voLVRZUf9qghqj
	 K8uDh2y2BFOkSIR431uOmFQvFpxyYjbc6heLiSlLpAQvWvzBFYawA1GMqV5gWKrhLaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ClBV72yDkbyfPOjSDK6Rlk/MyO5QhHvboXDod3Codrc=;
	b=InX2pcjN1VVgZ6cAdO3MeMunCm0l6Jg11LuLW7Cqk3k4ckJj9WZ9By6nhb+2H4Kx6DBC
	 QIXILfAVck1HNo+F4CeFG2Ak9dt77srZ/FEC9jQpuCqj2T3yV1jKkbYPce1w2nJongdjd
	 lwmHQLV5wmnbYXax1Nu2cPjH0sLhuluWYafMvtQH0ili75ryha5yqJgiRQ8XECBLXfuwK
	 2o833qZH07tMJaJuNNLD4p4obpY6GjAl1rMLAvJhWMxbz7UolqStuVl1NYwXeDSodi3pE
	 64/oViG3oQ0DDEKzc/ljA43ao+rR1dpsYF467aE4gvbbKhytLQg6pne4Hr90C8QT45Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdqJTcWD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A3F606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdqJTcWD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABEF01F01563;
	Mon, 14 Dec 2026 09:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240249;
	bh=ClBV72yDkbyfPOjSDK6Rlk/MyO5QhHvboXDod3Codrc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TdqJTcWD0DGzj7tA8jx5DwZZJ1e/gnhmT1BLWGVInUMizGYwj3BOtCuQo+r9/+nZX
	 YC/0YhZXf7MjT970b2gv0JTggTUzIev24z3MHddaRUUelXBs6XHOC2/CtC/lXM7KxW
	 lz5yguxI3mAbWQe62brH+AErVUu9XE2HEcjyx+5atXw2cwu3V8xe2t4Qvmk43OHJgo
	 ADwZDCEXH/bdaC162casOKsT1VoIbcv8k9MDZVTnpduv2ExjXI9ffFDXz/FyNaXRoo
	 uEB204WCeLNta/YbY+z2sbRjpJbbIUqq+xx9NKYjhxfN/zONQgXYzaS5Qp/2d07L4h
	 glosuUYSnhPLw==
Message-ID: <sashiko-outbox-268178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: remoteproc: qcom,sm8550-pas: Add
 Camano ADSP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-camano-remoteproc-v1-1-baa2d65934cd@inferno0230.in>
References: <20261214-camano-remoteproc-v1-0-baa2d65934cd@inferno0230.in>
 <20261214-camano-remoteproc-v1-1-baa2d65934cd@inferno0230.in>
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
Date: Mon, 14 Dec 2026 09:24:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: remoteproc: qcom,sm8550-pas: missing Camano ADSP
  allOf entry
--

commit 24aafdac0971443d8e63a38ce7f6b5735a90a36e
Author: Aditya Choudhury <mail@inferno0230.in>

dt-bindings: remoteproc: qcom,sm8550-pas: Add Camano ADSP

This commit adds the qcom,camano-adsp-pas compatible string to the SM8550 P=
AS
binding as a fallback to qcom,sm8550-adsp-pas.

> diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas=
.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml
> index 99e9aeeb4f62c..7845e984ce977 100644
> --- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml
> +++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml
> @@ -34,6 +34,7 @@ properties:
>            - const: qcom,hawi-cdsp-pas
>        - items:
>            - enum:
> +              - qcom,camano-adsp-pas
>                - qcom,eliza-adsp-pas
>                - qcom,glymur-adsp-pas
>                - qcom,hawi-adsp-pas

[Severity: Low]
Should qcom,camano-adsp-pas also be added to the allOf conditional for
6-interrupt, 2-memory-region variants?

Every other compatible in the qcom,sm8550-adsp-pas fallback list is in that
allOf block to enforce maxItems: 6 for interrupts and interrupt-names and
maxItems: 2 for memory-region.  Without it, qcom,camano-adsp-pas falls back
to the top-level schema and dtbs_check permits up to 5 memory-region entrie=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-camano-rem=
oteproc-v1-0-baa2d65934cd@inferno0230.in?part=3D1
