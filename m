Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604065;
	b=vq+4f/9Xt/Fuw6xm38U7ZeAaf7ozD0/rf6dFbB7Iim/dJIfypQP8EcVJ2K8DWi56azh0
	 zm/IQQYRj+clfuI5rTetIzxYL00wubfLmzE8i0MK8CdDDLg9wc/aQej8++honXHUP4W1j
	 ARbOPFKyv0asu2oXXen9j3TO78nIgJHPQg6quAhmWXrMalf+Pc0McdTwttzpalLhiKawq
	 EFspU87iDWkDnF/6/gIVuXo37buNAubgUjc+T9JQRaHPt2UocUHb/uxB3aUGevOUQJuDA
	 AEMVx9yQOCoNCc6b4O0dLBYWHd08JtkXfeNcvGDMJYUDQG1TvJd8kidg0xSot+Nrw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p+3tOI3oBJdJL+IJj4Xu9PsxRcXFA6cbURUwOAytpEU=;
	b=FfYA8Wx/gOfZwM3t5jG3B1f9iQFYfVE+XTRNmNZoQtcSbY5c/WQbPUXXD3LUABA50sno
	 Ae060b0e7EoZQrNHSPlGSkXefO6NpOnvfwXxpANR7D9HgGEO9+5wuTl3TdqwvHlUk1jiU
	 xd9O69FNom87PBD+9VO53lgxKefCatDDtxQLjVF/AnPWHz155GMdOCDXoZsXbmghIjEjm
	 qSZC+gFzq/IVbIc1HFHMXNhyxNKKnQUlWsVrvM31di+1Dx5T3VN/egER0K7cf6rT2FO+C
	 OZgIyZQGnLUExo0nREtb199V15gwDDphkndQT+uB1Of98bFmoNfmDqp+P49iKLY/THA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFNDY0vn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369AE606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFNDY0vn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928481F000DB;
	Fri, 18 Dec 2026 14:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604064;
	bh=p+3tOI3oBJdJL+IJj4Xu9PsxRcXFA6cbURUwOAytpEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TFNDY0vn+ttnzpAYFs+hJG76dppgrcMaVIlg3MGBsZVNpdBvHfvFuNpcA0U/6AP5E
	 3p6qe9LKh9R/2dTPYDK+u4Lm6HAffk0901Y46igIAt7uNWNB9jC79LOG58y/y8M8SX
	 GMv3c7OkXOTMrwxwgt1jjjC3q560JBWCPgWyqY8YdIjcCwFLF2S7Bys4uzIaPqC0FX
	 fa6Qd1TX+BjVvt5OSxWcsYDpcWuPBs9bCR1GJ9H7Gy2O8dZip4q1aNf66NHli4FNPb
	 D3PmVo4owm6jfHoWTwP9e20BxWTQCEs8OXsMm6AAaGG+YxeZ76Dwd6AdwaR61nVU2Z
	 0VyJ10wdWjJiQ==
Message-ID: <sashiko-outbox-277921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/10] dt-bindings: interconnect: add the Qualcomm
 SA8775P Titan camera NoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261218141704.3506896-4-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-4-atanas.filipov@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 14:27:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: interconnect: sa8775p-camicc omits SF
  interconnect path
--

commit c4abaad3f174f3143808b1e6101b9057cd285d49
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC

This commit adds the Device Tree binding schema and interconnect ID
header for the Qualcomm SA8775P Titan camera NoC.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-=
camicc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-c=
amicc.yaml
> new file mode 100644
> index 0000000000000..b3f8d8cbb0e38
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.=
yaml

[ ... ]

> +  interconnects:
> +    items:
> +      - description: config path from the CPU to the camera config space
> +      - description: camera NoC HF port to DDR
> +
> +  interconnect-names:
> +    items:
> +      - const: cfg
> +      - const: hf

[Severity: Medium]
Should this binding also include the sf interconnect path and
SLAVE_CAMNOC_SF in qcom,sa8775p-camicc.h?

SA8775P exposes the camera NoC SF port (MASTER_CAMNOC_SF / qnm_camnoc_sf
in drivers/interconnect/qcom/sa8775p.c and GCC_CAMERA_SF_AXI_CLK in
drivers/clk/qcom/gcc-sa8775p.c).  The sibling qcom,sm8250-camicc.yaml
and qcom,sc7280-camicc.yaml bindings define cfg, hf, and sf.

Locking interconnects and interconnect-names to strictly two entries
prevents SA8775P DTS files from describing the SF path without later
relaxing the schema and carrying backwards-compatibility fallbacks for
older DTBs.

If SA8775P intentionally omits the sf path, the commit message should
mention that alongside the MMCX and MXC rail difference from SM8250.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141704.3506=
896-1-atanas.filipov@oss.qualcomm.com?part=3D3
