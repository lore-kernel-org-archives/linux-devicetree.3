Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996872;
	b=I2ecwCLae4L2VDI1KV6mBISPaYGgkYf/n3jDYFugDmsmgHFYbAKdwRph2WoGvYmC3i9I
	 xIlHbKgeRcGxuWPDsDRXwOu+w/+k3VGY4DoJmUJuFZnGonXKY6NLy7JpzmIcTsc8gvhUx
	 bZbpLvqNnfUbGoXjaWy/AKCHmquLVY+JpJMOukKzWzKyk4PzEne4nLscnq8SujCh9FcFd
	 wxsQ9oq7ZY+OKT/G7TPqNs4DWVPa8tXboK6bwDtlW6w/38uNnXJpNO4pj90nbFtOZkn5r
	 cgZ8zB3eTWQUhGQAkd0zP64MSTGn2V5Lj7nwIi0u/IBnXH5Jv2ohIYjlUQCV2HTLRaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=;
	b=dE9EHkenX1e1uUp/6ncGE12op59vcYQBhCrdSLYcsMbVoh++kVfTVWUKUsRWT6WE0VhP
	 /GIwYaFIKfsnqChkFAXQEwBGf7Drcq5pZPuKc5boI2YLi33h8Ne+pmRupKrAadl+eKV/1
	 RzfW9qSDeeSN8XEbQIYgWOtMUYQqq1j7eIHdY6ddFXL1SBQm/E7jeg8KeEGsjx9ZYf0rO
	 209nX9C5RwAogbm8JvRl9oU/pCsCVcXrgxZI6rqius8SyQe0DXS5j7aUpOS8yYuxJrlMd
	 f45c2MRf7NtaMWcOWGRJ9X2BSd9eT+YgBL6czrJtgijUM2zgbUpPQYMINtqLrmnuZ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzuRDLVk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL1dhBgJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0026A606A684
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0026A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzuRDLVk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL1dhBgJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0kV5S680141
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=; b=Iz
	uRDLVkQcH0KIk7IrP3Y9CmbKXXjFywz1HPU6NRgt36wYW1WyYjUbUO7EnMpxgFTv
	zzLQpArfmMsEj01yOaKFXjhVr8QmykcEuP8JX7IhZ6lygZA+ShJhqY7ztDeTWN2/
	3Fb1BEDtTEqxokgyfd2FsTJo7hPUeMooH+LE11LYh7tSIhsgoe1ZFntIGY4QY8bj
	Hl0A5kBxJNoQO40jc6BPMHgc2kDrIXuxCPxHxEQPGpEpdVzTWRwmKxPUGlImkObp
	uxDkVEeEbaOwwr1on7pPnmaLwT2dqD92oDxk2zdjvQzNofAr8JkFrCRs2zrOZ5+S
	eINiZb4IwAI2Iw3tP/aA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb2anf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:34:30 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b8e33a8047so22422877b3.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797996869; x=1798601669; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=;
        b=VL1dhBgJbT4HQahr0J5APZ+iG7KI9kkp1LX4LVrd3wJ/G8paQCa9ZU7VBwP1cwqX6T
         /gIij1NnLPf/ep9qNDHNXnwy+RVdLjiBcXnNnkK/R33lMj/Koi3NgUoeDjY2oBrueqji
         Z2U1kxZI5z0E4k357DjwKNwEUJTNhJrZ443pymIOtm0MIuoW3Gx6AaUoffz7CyOYFVfE
         BzQ26YGZxFCuoS3d8oHv7iYdTNsLoJuxUTwPnwnN7jSoUWMRnXZb5kF/net/Qhndpvos
         pq+y+VuwERuoe/Xh30S638a8f5g2XG5sariYC/bhqN8NNQ5DUdT0dvQIy3mLhfpuGIFw
         i6TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996869; x=1798601669;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=;
        b=I9b6BY+/y6dZiDVbPnF1NbxhGH4n7V3PjuWd2Zqy8e1W072zCgz22NnXqelGQHX97j
         gt5vsJrFfF3HnOeOa9IbFXHeacDP0I97PE8Rfd1urQSQuG7bsw/To05IwiPxv7wPqf1P
         W0pZvuNnkYbRUNVogOxj9wIeQHOV9kbGZPCdXpCWtVokAYumCJogRUIq/TBkRuBPawsm
         w5fEutrJKL2FRM9F9JUayMZXICPd67PvzZnMy+YnzMVH+DK0yo0T+tQJLsEdNNkF9uwf
         LUAiJS8MRkqE3kr8xKbabloLhhizG7CAV/7Zq2hy7eXX505ZTQggRM9RF7cHo7OXoMmQ
         aQ5Q==
X-Forwarded-Encrypted: i=1; AL+hErHIIa6OA+cS/ba9ljPizXAs6gfV/qAbI+rZJH9zwwg0zHr82h2UThOmw7SJusREpPAL67Ozo+GfBA9+@vger.kernel.org
X-Gm-Message-State: AB4q+uFJFx93URTv4Fo0hSGoXyotp3lE7oyGU0T8dmoE/hPMXWZLiQAV
	LA5qzxjJFXeA4HF9vPQ96OkJfrg1Q9hydRFdeD/ViOdPxPxN8lrE9ibdnAJb6Bcyp1KmtxiwYQF
	Tlld9w4NH96vJQYVPNFzaAkGkDWSQ2mvESa+Uj+eXHYsao7J/k2Fc2rz54k66nl1L
X-Gm-Gg: AZFdTZcZqI9y1s1Bt7KsiF6QHZaCSDC/mN7mWvSS4dIyhephRTuBwz52faGLNcP18Cw
	AODuloKA3dLJX8yQWZjugraW2IvwAJBoUNhkDv+2ZFiCL9p+kQLHjwE0AtHEhL8VTYJOByRyL7u
	+w9hZKjgZPaGptSMOvYdj2vhGWiTXap7pJgS15otolfpMQEl2SB6S3Y4q2CbtUtHt0TjhGMMKLp
	d6+wDeJrOQF+r6MZtIRJF6hIkaSS5rMm0zBCdmmPevEQ9ijlH4G5aFGEuBzpvGOIfuv3GYcwUVA
	8wExc/XGUMR8idwHoFVPW3bWRjbacEFZFbddESO8WXAk1wGW2cGxEl2ZyVKPI9ZVgs5vxpjbEsB
	u9pd0JWajQ3wUo/fgWErmsIr0MtaJ9oRNbcripu625l9RQegoV1JcBFfz0/GKD3Izbm5j+JdTQ0
	vLF+76s6abt9fkMX50+GVn1mce8ZZq6it2u3YqxXep3x7OmRyLuxOfGJs=
X-Received: by 2002:a05:690e:1488:b0:682:1d76:e858 with SMTP id 956f58d0204a3-6821d76f48amr721225d50.74.1797996869214;
        Tue, 22 Dec 2026 19:34:29 -0800 (PST)
X-Received: by 2002:a05:690e:1488:b0:682:1d76:e858 with SMTP id 956f58d0204a3-6821d76f48amr721220d50.74.1797996868769;
        Tue, 22 Dec 2026 19:34:28 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a5ff0sm5012461d50.4.2026.12.22.19.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:34:28 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/3] phy: qcom: qmp-pcie: Add vdda-qref supply for Nord PCIe PHY
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:34:27 -0500
Message-ID: <179799686729.33362.13800699289377438563@oss.qualcomm.com>
X-Proofpoint-GUID: EWbizFF4-zkKx-R7h3DjV52KMbUIpCvd
X-Proofpoint-ORIG-GUID: EWbizFF4-zkKx-R7h3DjV52KMbUIpCvd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMSBTYWx0ZWRfXyqUGcug4Tg/m
 imCa94RqH1jk4cO1AGiuwEv+Gs6+V22yLjWO5onigjwCfemL9R8oo4rT4gtvKPqHYltYWoQ6LWl
 Gm7hind4YgDfyEeL7GZgCcR/Pqf8RA8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMSBTYWx0ZWRfXzILc84NqOaMt
 jF2Q6R/AcnVMEYQpW8F4NmT8V7ITOjoTXPkW8FOcICLtfebAqXsCVKjMsd7OEZ0WmGfhMJdviwc
 fqNTQWfom/j3AFzbh2nuwDcYCpaWk0GuF4gf2lEtcXgIfCvXZBMRCTm4xthtIZuYfqKahqlJYJl
 fNWT4oUSBkKJWG6Ex2cValz2zpIPZkknP8IbZOsHOrdEveW5CHq5x59KUbb6chEmloDEJ69v+Fp
 T4RabXZm8FyW2pClVCseZRFsPk28SGOrbkqfSDhYgv/C6AAzuUA/VGSnV9fA9dUYuqmZQJZDCrw
 aEQL1XS5lBS1Z6X+PQNCYw4aO4XIBZFYUq0VhIa7KClRH9g1oaI/xhN4e2rGZomlUUn0gbVM8s/
 RTPGeRuMP4veDzpTCXPfRfw4htGQ9ffIlM7NZQAWHEHJYzjh1SFpF13GLIYsr0iVxcWW5whteiS
 q4utnzr7ReiOgFGY+Cw==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b4146 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=v90EuWOTxZkzZNTN5RMA:9
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230011
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 22, 2026 at 02:21:16PM +0530, Hariharan Sreedhar wrote:

[...]

>   separate from the per-port PHY and PLL supplies. The supply is currently
>   neither described nor voted for, so the refclk is generated only if the
>   bootloader happened to leave QREF powered.

This missing vote also breaks s2idle on the Ride Embedded board. PCIe1
to PCIe3 bring vreg_l2e_0p9 back up through vdda-pll, while PCIe0 uses
vreg_l1e_0p9 and doesn't. If PCIe0 resumes first there is no refclk and
the board hangs:

  qcom-qmp-pcie-multiphy 1b00000.phy: PHY power on timed-out (port_a): -110
  qcom-pcie 1b80000.pci: PM: failed to resume noirq: error -110

Resume order follows probe order, so not every boot hits this. The other
posted fix ("Fix missing shared vdda-phy-a/vdda-pll-a votes on Nord")
doesn't help here.

I tested patches 2 and 3 on next-20261221 on top of that fix, with PCIe0
forced to resume first. Without patch 3 the first suspend hangs (4 of 4
boots on two boards); with it, 4 of 4 resume.

Krzysztof noted the supply is in the wrong place. Nord already has
TCSR_PCIE_CLKREF_EN in its TCSR clock controller, so it could go there
like the QREF supplies in qcom,glymur-tcsr.yaml. Happy to run the same
test on v2.
