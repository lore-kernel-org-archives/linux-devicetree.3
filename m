Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528631;
	b=rJ9cH6fpAPrLYU1b/vGmBqwSssBUARi58mg+EMl1xmGZfCz2HSTuJzE5c2E2pwohjTD6
	 OrQy4iDUWtWk5XAEPxJ76S8jMCrSdpIvXuYsvqYwVO9xzluDM7gEn6EAw0jpjlMyMg8eq
	 hP4KqBj5X0LfXu/k8iqdhCL0i7KXVvg+ISxGwgu5UKhHai5UlMpSfFuztvDArCL4Ch92B
	 JlBGum0BwdtFACijVtv1x6OWdqM8eHsdMKLelWq7/XKUt0LkVVwo1sma76759EjSWEaSc
	 vm9UOnwpUJ884PE8Vdct/NgE413eO90UxdK3hrn2KBnrhwGZy5dJ5mV1JRFBjXSPsLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y+YWVnxUxLaUv1kbR1AitpewNdO8qNmbDGra9m8/C6o=;
	b=wj+1TXFPx2xW84OzdyS9iHmSNe23wyREP8gsEUGQMoLYO/lmEI/eFpZXGvv8J7cOIpRY
	 dnyyeHfwcSJZ/UB75zDGGxVOtZfw/x1zYZWFbGToA2RvJptVTNmEInwiVeyQ09hRFPBfM
	 /N4DuLhBC5zcDSPPEQNU1QKy5nEmXcfQXWh0Cx/rhcaAd+o3FXHFlLgoPqVDf7z61MrWV
	 Ju1YzAKVHWiCiYPxGPxCY7aizUZjr7Kd9hAPXDqTK+xmdbD44LRiNzNWgzguTIzuPqwp3
	 bpjG3AIy/5vKx6lnfwTQF4qeo5LJZqjpdMDOHFaRwAvVSbxjuxn5IPmFoQvTRodSJ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku8VLabd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D5F606A31F;
	Tue, 29 Dec 2026 07:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku8VLabd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04E661F000D9;
	Tue, 29 Dec 2026 07:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798528631;
	bh=y+YWVnxUxLaUv1kbR1AitpewNdO8qNmbDGra9m8/C6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ku8VLabdps7p5VQtH2w9XAAp5wq2kXLYB5fQ4xB9h6tIzZQdG05dixnwGDIlWi/np
	 6FM45CIW9ajO6KCpWCSrM2YVZGo5LTe/MPdIVVIfkdySGvJxFE/8HDhsw4Bo4AfT9X
	 daxqXDrkBkH+eL7v/+D0i3kqV4y3fZ39zWBnuz0utQxlDpL7wyb39/Y7ECxFWRVOXs
	 jy57FvV9+W1X9QTMbKpiT9s4mMsRcIXtVU+3BGUIDTQ26c3OjQRyNaXwz/fWdPUYp5
	 o/zNn5Wvf9k8Q/kXBj4vALUAcASWpeCRRK31O6a6Cqp2VgSYSRRw6H5e4z4s8cqQwk
	 Uu6XCOAlrAQLw==
Message-ID: <sashiko-outbox-291239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 1/6] dt-bindings: firmware: qcom: Document
 TrustZone diagnostic log
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-1-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
 <20261229-qcom_secure_log_rfc-v2-1-e04302779d2d@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 07:17:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: firmware: qcom,tz-log example mixes mmio-sram
  and simple-mfd
- [Low] dt-bindings: sram: unconditional qcom tz-log pattern in generic
  sram.yaml
--

commit 3e88c9da4ab488f668736a72dffc690ea0df36fa
Author: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

dt-bindings: firmware: qcom: Document TrustZone diagnostic log

This commit adds a DT binding for the Qualcomm TrustZone diagnostic log
pointer in IMEM and references it from both the Qualcomm IMEM and generic
SRAM bindings.

> diff --git a/Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml =
b/Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml
> new file mode 100644
> index 0000000000000..3055bd548cf62
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml

[ ... ]

> +examples:
> +  - |
> +    sram@14680000 {
> +        compatible =3D "qcom,kaanapali-imem", "mmio-sram", "simple-mfd";
> +        reg =3D <0x14680000 0x1000>;
> +        ranges =3D <0 0x14680000 0x1000>;
> +        no-memory-wc;
> +
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +
> +        tz-log@720 {
> +            compatible =3D "qcom,tz-log";
> +            reg =3D <0x720 0x8>;
> +            qcom,tz-log-size =3D <0x3000>;
> +        };
> +    };

[Severity: Medium]
Should this example combine mmio-sram with simple-mfd?

sram.yaml does not document simple-mfd, and commit 33cd898a0f06
("dt-bindings: sram: describe the IPQ5424 IMEM as mmio-sram") moved newer
Qualcomm IMEM nodes to mmio-sram specifically to stop treating IMEM as a
syscon or simple-mfd.  The in-tree qcom,kaanapali-imem node omits simple-mf=
d.

At runtime, sram_probe() exclusively reserves the full parent IMEM range via
devm_ioremap_resource() and never populates child platform devices.  Adding
simple-mfd causes of_platform_bus_create() to instantiate child platform
devices whose memory ranges overlap the parent reservation, so standard
devm_platform_ioremap_resource() calls fail with -EBUSY, while compliant
mmio-sram nodes without simple-mfd never instantiate a platform device for
qcom,tz-log.

The example should either drop simple-mfd (matching sram.yaml, with consume=
rs
looking up the node via OF/phandle) or use a legacy qcom,imem.yaml parent
with syscon and simple-mfd.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/sram/sram.yaml b/Documenta=
tion/devicetree/bindings/sram/sram.yaml
> index b09a70b3d5765..09295306427f4 100644
> --- a/Documentation/devicetree/bindings/sram/sram.yaml
> +++ b/Documentation/devicetree/bindings/sram/sram.yaml
> @@ -75,6 +75,9 @@ properties:
>      type: boolean
> =20
>  patternProperties:
> +  "^tz-log@[0-9a-f]+$":
> +    $ref: /schemas/firmware/qcom,tz-log.yaml#
> +
>    "^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$":
>      type: object
>      description:

[Severity: Low]
Should this Qualcomm-specific tz-log patternProperty be added unconditional=
ly
to the generic sram.yaml binding?

Placing "^tz-log@[0-9a-f]+$" in top-level patternProperties binds that
generic child node name to qcom,tz-log.yaml across all vendors' mmio-sram
nodes, and permits tz-log children even under compatibles that sram.yaml
exempts from #address-cells, #size-cells, and ranges (such as
qcom,rpm-msg-ram).

Existing Qualcomm mmio-sram children already follow the generic *-sram@<add=
r>
pattern.  Dropping $nodename from qcom,tz-log.yaml (like qcom,pil-info.yaml)
would let sram.yaml use tz-log-sram@<addr>, or this patternProperty could be
scoped to qcom,*-imem compatibles with an if/then block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-qcom_secur=
e_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com?part=3D1
