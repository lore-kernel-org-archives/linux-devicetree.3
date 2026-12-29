Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566787;
	b=jnV0B1W5dgMuzhEtJHDWS+0bvg3b8+gt5UIla9KJ91KRmM2Wi/6Um41vIBkId/HHPD1C
	 YXXqFbVWGKdcbNcxRnQvE1hgvfRxGE8s+9nkwbOD6RvAopTYtXjRbMhx6MQNMB63q37UK
	 nzXHpCW8dhvkoCGZsOYZ8GytWwXOWZs74IbxysdMprHONd0po5uXdBXhYIpQjN3rLHxKv
	 0/1l/2YPSugAQ1bq1eJqie3sdIzJhIMR0w0PKxDqeC2VRI4WsNFVsnkLBpK3RPlKZQwvy
	 MD+QlETk+UnHSFGUiF4xjdnmyPRTXfvi2tu91XaygdeJbJK8UcL0uWKysFaJZVpCStg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XtT3CVicwGnUEeJ68GiIo8gHu6IVz9fWA1u/qJ9m/3w=;
	b=XrJ6XR7VshY9m+ValbO5rHsmWlyWAAbLmaE+ivoJQTwfWBumk2icPtqdrEUVzt9bhjJW
	 aOR1OIn3zaU57+RJrUgKnWvsfc3ppnj370sazhuc3XVuJydawH7u7KrdSein4sNDM4UfK
	 LoZUeiC+eDSgV2zZ/0ILLEMLt5Lr7/q15IJRtAVs2cnEQHnaTFg0rErld/Ks4a/XtGyyZ
	 C3fhI5kgmZJuh6wiUBjrkNYXIjVwuN4pBFz+lCwohutQhdJJrQpKXfW2157I+Efzh+vTH
	 Vz2Dng02uI8dlcJZUYe0a+zMozZUh98C12untbnDyndujs76GLa227RW9pSztMj+JUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/pQ2Dcs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CCA606A31F;
	Tue, 29 Dec 2026 17:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/pQ2Dcs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4694B1F000D9;
	Tue, 29 Dec 2026 17:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566786;
	bh=XtT3CVicwGnUEeJ68GiIo8gHu6IVz9fWA1u/qJ9m/3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J/pQ2DcsaHBqKbd+1oeTnPWqEc1EGP+PrjmoRKfaA5rvr0HRFRP8dRcmlh3QkL8bz
	 KEz/g8ZgK13oxdrCMbyIK/1EibSTepACJgjkkJzOnuxfk76zkTH6Js1QwcbyFE8/dL
	 /dA44U2L6js0dZhLDg+uwJHQ2eu1mtik/9O+GoHuvCKqs7lHGAxZkQ1wE/yKNifCA4
	 FuLyOOd47MG/MnZ5KNhoguEQ45+n+T4I+LtP1ijqxydfISGASCCgrOstB70F20t6gd
	 MHwGCUxt/YOW65RsfO2vOFSBanVqU5IRz7HIG1JCvcZOpN5jmSe+DX4l0Y23pBOF08
	 Fj1EQbGvd+dFg==
Message-ID: <sashiko-outbox-291926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] dt-bindings: interconnect: add Qualcomm MSM8998
 NoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-msm8998-icc-v3-1-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
 <20261229-msm8998-icc-v3-1-2a9e88f2cf4c@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 17:53:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: interconnect: remove unused qcom,gcc-msm8998.h
  include in example
--

commit 482e5b2cf188a4bd5a92d0c6175d5b6b76157b2c
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: interconnect: add Qualcomm MSM8998 NoC

This commit adds the device tree binding schema and interconnect ID header
for the Qualcomm MSM8998 NoC interconnect providers.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998.=
yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml
> new file mode 100644
> index 0000000000000..3e3a947f27ee8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
> +    #include <dt-bindings/clock/qcom,mmcc-msm8998.h>
> +
> +    interconnect@1008300 {
> +        compatible =3D "qcom,msm8998-bimc";
> +        reg =3D <0x01008300 0x77d00>;
> +        #interconnect-cells =3D <2>;
> +    };
> +
> +    interconnect@1740000 {
> +        compatible =3D "qcom,msm8998-mnoc";
> +        reg =3D <0x01740000 0x10000>;
> +        clocks =3D <&mmcc MNOC_AHB_CLK>, <&mmcc MNOC_MAXI_CLK>;
> +        clock-names =3D "iface", "mnoc_bus";
> +        #interconnect-cells =3D <2>;
> +
> +        interconnect {
> +            compatible =3D "qcom,msm8998-mnoc-ahb";
> +            clocks =3D <&mmcc AHB_CLK_SRC>;
> +            clock-names =3D "bus";
> +            #interconnect-cells =3D <2>;
> +        };
> +    };

[Severity: Low]
Is the dt-bindings/clock/qcom,gcc-msm8998.h include needed in this example?
All three clock macros referenced here (MNOC_AHB_CLK, MNOC_MAXI_CLK, and
AHB_CLK_SRC) are defined in dt-bindings/clock/qcom,mmcc-msm8998.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-msm8998-ic=
c-v3-0-2a9e88f2cf4c@oss.qualcomm.com?part=3D1
