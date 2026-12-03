Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294839;
	b=HB1VByTWTDm3+stAQRb29LhZ5Z+1CnaQ0vtDOOUq9zYHTjM+wNHmu0yF28yDwWLwwrGl
	 2B6MmAhqoNi8QC0hDjti85GSJoPoSZcC6M5cY+lrebXDJ33HQ5xK9K/3yQOqKbS62Avmq
	 fvCKAiTNq89mL0Bub3b3VpEHBfacmrRKLas0qT+TK31AQkA+PAjCIgbuKq4zjMNtNjQyE
	 GK9jA3HYpfqXD7w2c+Ou07P6NH+G4RlgI50UmYo2I10BIGcuZDufxgZgiOtW4g2CeByYJ
	 KAEHdhEnKQ25NvpL8VnHQPnC2EIJdfBZuoJ9sV+SyL8oXf+KyCocBXxY97VJaD36MBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=s9JkNUobCKMVQD5nUR35ZUAK1qRf/1lBXPBnD5wb4e8=;
	b=HhSKodwi1N6WFvp/N2qNNjIjxX31gE3fNMfn2aPcB9dD8E/XfWjRk+PGzJhJVdFTE7Iu
	 ZtAZGndYege5Sd2lOcKKR/tOF3oQMQlz6kEM8jPVRiUnu7znS3RjgG8a2A3g/Fwz1QGju
	 SrMb0Jp1wmVeCUM+RK+CvocXRr0kU62HwGK+un6SejbK4lc2XfJ5ViktiVyePFNdVyJwV
	 dUI8XW5lUUXc1220L3OOJoPnzFLDVR5pL+x9pleahJy7mW5RsFYxkPD8ctf0SySoFVJBJ
	 zI12v+IuInw7WdfZk64AihDcZiQW/nQx5/uCRTX0Ko3WMDQH7+j9csIjkOtwxUIR1SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UY87+ABB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEC7606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UY87+ABB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72DAE1F0089A;
	Thu,  3 Dec 2026 10:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294838;
	bh=s9JkNUobCKMVQD5nUR35ZUAK1qRf/1lBXPBnD5wb4e8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UY87+ABBMbR0SI6vBxslM75DhFJ1n7yXK4jRWTmMl3b6u77OFALaW8Ng/Cukir7iV
	 vtfBuMkj9ZdfRSejSHJIl8LW00TmA7/GUzyDEvPilvLAhncFNZxcRuaaE2wpchu5pv
	 4nMmS6yeXhWYeLZpPOivp58p/vfFaVl3jgxjPRWergKxoRJOvlKSfbzqiMOZ0xB5YL
	 RQjC3IeWQNkYNHI9GcEpXnTNxwF6bjbJ2wYABr0+TQB5Us3hnss865We2evYP8806i
	 PtPOYYOthUEADHWOnuW/fEaZfbRNMscDhnFpa98YZrFcU9v2vSn459l1wFHM3IGMIh
	 5i5eNYKvqXfKQ==
Message-ID: <sashiko-outbox-247607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:47:18 +0000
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
- [Low] dt-bindings: display/msm: qcom,nord-dpu ordered after Nord MDSS
  reference
- [Low] dt-bindings: display/msm: inaccurate SM8750 DPU delta in commit
  message
--

commit 25e4c011f550841e0c4008111b3692ae88d7299d
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc

This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
devicetree binding schema.

> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> differences against SM8750 (v12.0):
>  - Added DSPP blocks
>  - Added INTF6-INTF10 and removed INTF1,INTF2 and INF5
>  - Added one more DP

[Severity: Low]
Is this list of differences against SM8750 accurate?

sm8750_intf in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
only defines INTF_0 through INTF_3, so INTF_5 (spelled INF5 here) was
not present on SM8750, and Nord also adds INTF_4 (used for DP1 in
qcom,nord-mdss.yaml) alongside INTF_6 through INTF_10.

Similarly, sm8750_dspp already defines four DSPP blocks (DSPP_0 through
DSPP_3), so "Added DSPP blocks" is imprecise without noting that it
adds additional DSPP blocks.

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dp=
u.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
> index aa0cf0ec5b93f..430fa02d18a70 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
> @@ -19,6 +19,7 @@ properties:
>            - qcom,glymur-dpu
>            - qcom,kaanapali-dpu
>            - qcom,milos-dpu
> +          - qcom,nord-dpu
>            - qcom,sa8775p-dpu
>            - qcom,sm8650-dpu
>            - qcom,sm8750-dpu

[Severity: Low]
Should this commit be ordered before commit "dt-bindings: display/msm:
Document Nord MDSS" to keep dt_binding_check passing across the series?

That earlier commit adds qcom,nord-mdss.yaml with an example node using
compatible =3D "qcom,nord-dpu", which fails make dt_binding_check until
this commit adds the compatible string to qcom,sm8650-dpu.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-nord-drv-d=
t-v4-0-a899d23af07a@oss.qualcomm.com?part=3D4
