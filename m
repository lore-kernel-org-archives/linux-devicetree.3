Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145819;
	b=tXymMwWSjNTbhf1w2VVT3IZFoaTTo3ImTvqUDaBZ04nTqpqWkm9rdONlen9cDHfm1TmT
	 T8sRMH1yqenavFUriQnkPMdjkgF2I4E93C+5xURBwTEEQGAaEc+vb/6vo79EBlccl3d6w
	 dNsYooXiqYXiySiC77ALKOlSdk288OsSrp2OTifvIk/1QyQu/uMHiO1ZZbAtBIdtW8rsv
	 G8fV+ruB4nWO1vGbaHC97WhMxEDC1YdzZFZipqyrtN2KIQ91URGxVJPC1wOJBHNWJ+3e/
	 iHxQEbTSJ2G0Ms++TCfQLat6rLRcCFyTOzn9zAgtvARbaQn96DZ+M6PNgQbndYtl/vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Tav0mB+f9RjqxN8Tfvm14HqUXQYof/w1LxFZD4YVdR8=;
	b=Q5gR/hpR16Q6445+MI2HHqzT8ufWa2L5GozWc300bn8Z7rRHJJYriGGS7hMhMZnbe7Xx
	 Rm+2B3irWS2JSjALvEomEhaKlN8IERharFputvGj6mgAglbdH0boc0MhDOli4JLAhm2Ww
	 yUzsc646BB9RYG6nR9mYfldodFOvFLzKEWaiblRe/8PTJm1HCid2dTRhYNIVQhdPSsmSi
	 Hlq6ydbsXlA9F1PAuby4eiNLYG90pqEUlvLj9cPEW0hsOJfRPRk0Qcd7T8HwVw7oOv36p
	 LsHa9AP2j+jXCt4MS/GkD24nr8TiO3TmIxuC0jR6Pu79RsdvGzdT1A8jYa8u0UEauoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=am2WObD7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="R/tQ4qM6";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0398C606A68E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0398C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=am2WObD7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R/tQ4qM6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6jgj085455
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 17:23:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Tav0mB+f9RjqxN8Tfvm14H
	qUXQYof/w1LxFZD4YVdR8=; b=am2WObD763OgaCVh7eXUOCALpArQSp2OLIwqkR
	H3I/6xhj0CN/tr+ZLv8lwcCTzJcH7VJNnXD0KIFfzge2cabpZ8W8eU6wO1JN3J5v
	WzmD/xD56GvMDbSe7I3S64DNpDv41a0kHLKu4YbPfP6m3fcrDKB86tZUhj0WbYZJ
	CgHioJupFS6YGyUNnXVPNvatork+SkdfSf727C1LmKjSJ9SPrBufQIeofLNm4nok
	wC9Of/mHb72S4NmUPULFfu8juLxUEqqxPHLgrKps2CscQjUIAcJSmyRBneirIPsk
	dNMeYNDo+BmgTGDkjWte0of5dDT9njOPbtn4nkPx8rsZO8Pg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79nj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:23:36 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b588e4bd7fso7733810c88.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145816; x=1796750616; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tav0mB+f9RjqxN8Tfvm14HqUXQYof/w1LxFZD4YVdR8=;
        b=R/tQ4qM6Iv7wVOccaGfP/CapDEYGO36xOBNGTELgk+ND8BzQ+ZhBV011swUiyUQR+J
         cZ2WM4cNiR7Nrv7FKMScq2mJ/1StRZi1sv0fFVQEE6T2ltz5NumoNmqa906wdSQAzvel
         rPp63m3mx75dd3TNMPynf+KhxzQoAqU7WwhufnPEfh+gv0bgf6MH+O25yiAlnvJ3aeJp
         7bTQ7TkKutq7xMnxzk4+3nWaI69dYFebx8174bzCJU6zLK/5RYpvQlmda+sqlzpQb6Kx
         JWLEHJR7By7FoPv3FKsytkYHu5O9Z1RJIUB79VTUw9qzIGtr6krwxa0/Ley5m0Z+2VnT
         Ipvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145816; x=1796750616;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tav0mB+f9RjqxN8Tfvm14HqUXQYof/w1LxFZD4YVdR8=;
        b=qNxmSnViKa0HyZdFs0PvUTwp3cpBv5tqb/adRDcQ/uGfnjDr0GSC4YMyNYQDRSHvL3
         gVwj3KrcLcdqvgkGkj3olzSmKYigntG4P4LJW9ggMJjcpmYQg/3bZ0mLr7/Qg6ePCKfV
         YxC0i/qq7jtpf/34kH3xYo7WK02duSc4XTKgmz+G30oTBdZSY0GeNEXEivCwGAvCPbpG
         oe3NYZ3bGUvB0gEVcTTjyZ7Fg9q6eIvkeKhFH6MYIrrUWK+pvMUVV0ILqgsa4gf8IJD0
         a8VDm+TefOi55eai+icTGYa+XJaQ2ZQA+PpWG38bb+8ZLTfo3DMFknkjZTs+Ed4nbpM7
         Td6g==
X-Forwarded-Encrypted: i=1; AL+hErHqB16tSUjNmcim761dwR+0sDg84w5smmI6YmFp1sDlh9f1ELbba9PcQkJXgALMZb87GP2hUOZ6w9yz@vger.kernel.org
X-Gm-Message-State: APuU4Z82HUp3D6XXxvmZPOYI44oWSATZ2uQNthVv0XLh789bFolg/DKy
	w4kc8ya8uIstpc7RvXQKhqmO/5pzLW2dQ5fnonrK7YuuqL62LsRPLH8pBsWBkjMIhwL1W3laNLd
	MkiH+aX8WfP5B3/bAFUHgN64z3DEJm/xWm8ie9kFI3fkTJYEkyoh01iGVcq487yOL
X-Gm-Gg: AZFdTZcaK5dYrHBoS6RifNBdKvQTycokymO60pml04st9//IvdPSXS8dBT1odeTLoug
	sLKhyp71aWd/JEuSTHMdAH4jYF3a84Q1He9lVBG3K1n/LtZ5u7IKVL2/BNKmSVOpr8k2Lpc7yAo
	nruawQfQwJs/P9kRLg+oWMnlSm2KgJCZLT8JsRXfZitTbmvsWmB3UHAfJ3yZJ14GWs1JFtNDsT6
	sfgh+CsIVcXMq12Pp3gBomohtECGrn+2M+GBtl0qXsb/gE3J7HjPEHttbepM9VcDELQ8PaYcCHz
	nvk2U4c8eB+TBgVUqLT5G5fwSJIQG70CjxiBdYgGjwRaVhKXegy/w34VOn1v2Pm84MBzN0JX7fy
	8xeKr9tgzRrQdvNuaMqitIncZu2NAWco39MV80NcyiUdO7TBSZiX0BRcJQqPGCstMzcmscmW1bQ
	==
X-Received: by 2002:a05:7022:f8c:b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b55689eab5mr46312912c88.6.1796145815766;
        Tue, 01 Dec 2026 09:23:35 -0800 (PST)
X-Received: by 2002:a05:7022:f8c:b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b55689eab5mr46312876c88.6.1796145815187;
        Tue, 01 Dec 2026 09:23:35 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:34 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Subject: [PATCH 0/8] pinctrl: qcom: Add gp_mn pin function for X1E80100,
 Hawi, Maili and Eliza
Date: Tue, 01 Dec 2026 22:53:20 +0530
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIgCD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3fSC+Ny8+JKc3Nz4CsNUCwNDAwPd1KSUtBRTsyTLJCMjJaDOgqL
 UtMwKsKnRsbW1AFfC+EtlAAAA
X-Change-ID: 20261201-gp_mn_tlmm_x1e80100-ebdfd56b9b22
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXwAdPd1F+DY6u
 yPOuRP+20r2Z+GjWGeBye+rYoWLXnIUkCqfvJaEhkWaUmtfiXLCH6ZfbHYbGgTzuv9pa9jK11dh
 72sZ3358WgkFDc3yV7MpwHMpujEZkkK0HmxavGQSXPzHD2UI4C+DZI7XdCjbifM4NrO3SgXD8Cj
 SDRsOxWsRipk/YbC3ynmeu06ZEEVSdUr0DzFDQ6A9nGTATQ8z4modQB6Tp7QmjiOVKrCbrVx6bh
 w1txnVJYblcj8WpDMrzHSzcYhNkG1ygqz3p8lw/bTZVxM8MTocat6sKjopPefvPtJqyjBHvVMcO
 jjZJZs8RvHiyd+bhXbICARnRrAPRf+ssJiTwZZiPuiujlkM0O2NvU+zbZ4VQO41zCmzcr19MsOD
 6dZi8r7Zx+OnVm5dG104gja23brx4m1liTjluKnBxOLfDk9l2XjuNGBFtc3XPKTWd9eGKL1dDbf
 TDglp6+1sJGOmeAOsFg==
X-Proofpoint-ORIG-GUID: KhgPJlNrdpo0c8y7ANC_4yEf_yRIzP2X
X-Proofpoint-GUID: KhgPJlNrdpo0c8y7ANC_4yEf_yRIzP2X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX/8xa/UOex9FE
 o1KvU+mRJspBJYdU6giIRlCM92vfmhClYnYPAaPbfBZqesKvzcdSc1MKS/soYjy1WkzM3ZWHhJh
 N0AoBPdbBhfnVy4pEYJ/5uTR7jLfhMc=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f0298 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=aJ9CNv23WI8WlRNXfx4A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

The TLMM on these Qualcomm SoCs can route the GP M/N clock generator
output to a GPIO through one of the pin's alternate mux functions. The
function was not described, so the clock output could not be muxed out
from device tree.

Add the gp_mn mux function to the TLMM driver and to the binding's list
of valid functions for each SoC:

  - X1E80100: gpio53, mux selector 3
  - Hawi:     gpio53, mux selector 2
  - Maili:    gpio53, mux selector 2
  - Eliza:    gpio18, mux selector 4

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
Taniya Das (8):
      dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn function
      pinctrl: qcom: x1e80100: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
      pinctrl: qcom: hawi: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: maili: Add gp_mn function
      pinctrl: qcom: maili: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
      pinctrl: qcom: eliza: Add gp_mn pin function

 Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml    | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml     | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,maili-tlmm.yaml    | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml | 3 ++-
 drivers/pinctrl/qcom/pinctrl-eliza.c                              | 8 +++++++-
 drivers/pinctrl/qcom/pinctrl-hawi.c                               | 8 +++++++-
 drivers/pinctrl/qcom/pinctrl-maili.c                              | 8 +++++++-
 drivers/pinctrl/qcom/pinctrl-x1e80100.c                           | 8 +++++++-
 8 files changed, 33 insertions(+), 8 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-gp_mn_tlmm_x1e80100-ebdfd56b9b22

Best regards,
-- 
Taniya Das <taniya.das@oss.qualcomm.com>

