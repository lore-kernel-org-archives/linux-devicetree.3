Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796447609;
	b=bPD6xSwHm257vAEk2y62ULCa1UZwz3ZYfLz0MykpAGS/g+reddBBasbVgg1OcKv/YIZC
	 tlhQtSahiAQFDgKr450uOVpOI+Dqt4+Z5cGYuSRGAIQkKYS2MSLfqBeazaYpx4mLDTQZf
	 ax+Tj9kGMIWz2eT/nLu7aokOZ9llNE0fI9HKqNW+hpNQD9CBH77aYqU3ukBZlbqU7rzyu
	 BikAHpvvHhlFkIFvBlFgQVGCGUM4uSQ7EDfZ4vU44sJE508u9ZsGZel1JoCLidl+ROU9P
	 YwhwJKUGetpQREBgZqWTJn77Y7+LOEzk58WIE9M5Wj3f0pZ3PiB9ll3VfFx2MZZU8PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=b4312mmk3DOAIhgaemvnVbwLoxJ3wRe57xQcPB/Xabc=;
	b=ArpEW8uvMJ4NMxSFZqLnQegLMxfKPBbS+3r/fY7adILm46gmSjnj1qGzcJL2U4HfkG0a
	 SizsbpBig1QCdiSZpHE1Vk4PUxnruq1Abi/iqCczQD5ooUi7nD558fiBagBMi+WqMB55B
	 q0Y+MYfNU57vkYoR1sZCVxXJ4XgzhgFyF5SnyfOP6y/R/lx+R5gCj6kax9i8qgZi2QXJq
	 8Yqgo/9VTvZFwrkqNLXNFZsc0rc1vMJPYoF1XQgvfz87JZtl7b/bu/F7HGCePrADZkx6d
	 fur8Rj+OOSpZTPrBhRVMmoPm8lrNBFs4awMQ5v6U+p9r1/xY+cybV+dHpkuV0u9rXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoxtsL8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E403606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 05:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoxtsL8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D781F00936;
	Sat,  5 Dec 2026 05:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796447609;
	bh=b4312mmk3DOAIhgaemvnVbwLoxJ3wRe57xQcPB/Xabc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LoxtsL8b8y/Np7ulrXh6bscR9+llnZLpG3vKSSeN0u8HvkIuMclKqjOf5b73NfHba
	 34VmMhnLRYSMJm0ABDEBzJQs3nzOy1F1ACsbtM9JhAi8Ul99QgFFjngX9aNY5sJGfz
	 rv4+Fn1sYbmaolE4VO463YISjszP6/Q5XIfYoMEd2OOe4qVpt/YUjO0Slw9wqN5XmC
	 AVHLyxdRu8GZgcjEbkcEBti3aU33GGkgf3U3TFhrW5xKMLnTDiyMfrT1J2K6iQNG5t
	 fpTjEdNs1VD49+MRhGoE+CnZGH9+enasLSAvPZkJG2fGLsFdO+pNppdEvsmIU3cfwN
	 wKhPqSOZIZ4jg==
Message-ID: <sashiko-outbox-251112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: bluetooth: qcom,wcn7861-bt: add
 binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205050048.2994538-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261205050048.2994538-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261205050048.2994538-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 05:13:28 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: commit subject repeats redundant word binding
- [Low] dt-bindings: required list order in qcom,wcn7861-bt.yaml
  mismatches properties
--

commit b31c7eaed9f0db9855071f129f249b6277a83789
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

dt-bindings: bluetooth: qcom,wcn7861-bt: add binding

This commit adds a Device Tree binding schema for the Qualcomm WCN7861
Bluetooth controller.

> dt-bindings: bluetooth: qcom,wcn7861-bt: add binding

[Severity: Low]
Per Documentation/devicetree/bindings/submitting-patches.rst, the
dt-bindings: prefix already indicates a Device Tree binding, so repeating
"binding" in the subject should be avoided (for example, "dt-bindings:
bluetooth: Add Qualcomm WCN7861").

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861=
-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.=
yaml
> new file mode 100644
> index 0000000000000..cf88a5646b330
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml
> @@ -0,0 +1,72 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: qcom,wcn7861-bt
> +
> +  vddaon-supply:
> +    description: VDD_AON supply regulator handle
> +
> +  vddrfa0p8-supply:
> +    description: VDD_RFA_0P8 supply regulator handle
> +
> +  vddrfa1p2-supply:
> +    description: VDD_RFA_1P2 supply regulator handle
> +
> +  vddrfa1p8-supply:
> +    description: VDD_RFA_1P8 supply regulator handle
> +
> +  vddrfacmn-supply:
> +    description: VDD_RFA_CMN supply regulator handle
> +
> +  vddwlcx-supply:
> +    description: VDD_WLCX supply regulator handle
> +
> +  vddwlmx-supply:
> +    description: VDD_WLMX supply regulator handle
> +
> +required:
> +  - compatible
> +  - vddrfacmn-supply
> +  - vddaon-supply
> +  - vddwlcx-supply
> +  - vddwlmx-supply
> +  - vddrfa0p8-supply
> +  - vddrfa1p2-supply
> +  - vddrfa1p8-supply

[Severity: Low]
Should the supply entries in required: match the alphabetical order used in
properties: and examples:?

Documentation/devicetree/bindings/writing-schema.rst asks for entries in
properties: and required: to be placed in the same order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205050048.2994=
538-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
