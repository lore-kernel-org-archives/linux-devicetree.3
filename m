Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451960;
	b=EdKk4JSSqpy65Ub20ao6y3NGDT/KFchoo97KswrJa+Cwz8S6N9fK6Cxpgghym1RStEaC
	 gMRlZNqyXycnlfaL4t7xwriQ9sVs5QUCXChCc09/2DBQugHtEhI5cwGmXRUKvAIzzyK/D
	 3Lk2s5vLyLr/jgmuyyX5JCQfraOcSONDFeyN5Z4/sSfzSLh1ZGpWOwl/Y0PfDDixfKmwa
	 duSOG88jbJRRcfiYJrAIAkiXCVqu9VoxnLFKbxMjA4GQJyFDrtF/vc5xc4cLI1Iy7GIgw
	 mxQmCFwnnS+fc9uUuIfdvZKugQf76KzkUATptyWokPjM6VeC9P9w9Rf7QpnYeo75xBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zrM1U2taqMVUI8RXgX4jd4MTXimI3Qm00ld+rrTKQmM=;
	b=ultMF8po2Mg0SvMbabhwl5DHtS2yJPzQcCiPc875vJF2hoQ71QjMWi7nAeGaYnHxb5aO
	 8jL9jBZvZTl+dH/5/A6sbujgErEJl+Wwc+QzqKz9B67z8Lv3KkrxiyYQHhpol2fQkdfe4
	 4vv1GWFa0E1+lsnrPdeI11FrX/XQsKTU0qtUHCeA555zzckUOpFqWdCbGkbSiAK7GldQJ
	 3qWmZg9AjfSNFfs8vr2vZAiagxujeDGOK2u5FGhGrAJ/fnS1serkKZ5JRT1P1WtSSVMJ8
	 TlfTNAHEt+vOz66SMKdDpC5Lu6sT44oNAH+9nfg3uQjzImp8oOV+WvSdCtaASOHJzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIJ9YWGT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f681AsbB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21947606A686
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21947606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIJ9YWGT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f681AsbB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pH1Q381376
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:59:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zrM1U2taqMVUI8RXgX4jd4
	MTXimI3Qm00ld+rrTKQmM=; b=mIJ9YWGTSr0yUq7mXgSHc2T8rpBZbCD4jOYocv
	HTfYGTTvInDqmNfahBxn01+nDS8Dmd85xsWX0mUd5u1tif/oiSU2Y+YaUTx3Cr+l
	fDftd5oxbyQDSVgmTi67EONz2w61ZLyrJv8wPJb9U4Ff645xYGN1tqElnpzdgufC
	MZRbGzbOrR1oDpKy0AbYuo8YwxzkNPSsaWxJFg0gjYdvhLkBshIlhZGPoeFqKlrk
	e6ugTYONrZB4L6sYcf8GytCXjGUSG9pw6ijW9QGMCgpM3vQ5ufHqYeJds94D6rjD
	qVh2m+d7c1qP9EDBtpPO4kf5D/peVKImQF5RTSAkLAm6julQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns4rxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:59:17 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso4167314a91.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451957; x=1799056757; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zrM1U2taqMVUI8RXgX4jd4MTXimI3Qm00ld+rrTKQmM=;
        b=f681AsbB4rtwsz8pYYjH+rWIaKHKmxBMNh4bHqTltYhl10moMsT+UVH6xDXRxapXCs
         uiQir1AAL/g/UbMiG/ku2WW2l56A3Qi6wyM9L95o0JjbxvojVizzuc3GVAV/JHruHUKD
         UzZvrYrLpLrPO2KLjxQ/SysMlYtsjVh1vY1ub8IzoiLUtIPDdQFB6CKchGut6b3Zn4js
         Vu7vE6gi5aZTC0HCvkAfiOo2oVX7/Y1o+orM2BVP6f4rvY5ylzWy3/fL6bUj3cUQCZ/p
         PeIssD4MBsAk1lUMeaYGzxkXOH/xsIbTR6sRWgETGPOqHxa1q/XM2MGShA4VYo3vhUy6
         39Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451957; x=1799056757;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zrM1U2taqMVUI8RXgX4jd4MTXimI3Qm00ld+rrTKQmM=;
        b=ChH3lG9bCxdfXCdO6um+BXG/KY3Fuh4YkEWiUdufovjaDI28tAbuD8j7LFpnXPGYBZ
         YQ+6D55awLjjT5bsP2fDwqsDTyY+M3YaAFyZdXRFC99UuvTfydIqK61CK3lvK7ZRjX5h
         xfe11IWPrnWpuWRoi0GwEs8ITOCS23pLhFhocSTYfWrE+7LcvNj5q/WR2J/U4a3ELWuQ
         KRjVD99kKfA1W+F/cv3PEIPh6ncerVdjzohJ1To8+vpgT5EZkqbIoOMM/997lctlA0ly
         95evygprusfkB6ynDkfkJ6OcLLF66e26S78qnnO0G8bbphaAdRK1UOF5gHoqrNLcAo8I
         lNUw==
X-Forwarded-Encrypted: i=1; AL+hErEQDofa3/BJvLOo1ykiAEEMbKlTdb4P1GLXeQHRHmLDdE1G3jXqi1slwjmSC1Ibd6WJm4gmQQRbXFHI@vger.kernel.org
X-Gm-Message-State: AB4q+uGY5KC4PuBPTzoiHV8LqUchc1Bc1kGMRngC1aWTFLPfQYpUY7Fi
	VUtVlIdDey7llO7Hw7x5O2Vpt6z3xKcra1ZjkcAa/BqXMBkRNhvv77IWczhuceyhW/b2QeJEdr4
	EHNNhpjk8fDYL0DdtzC8YHxYy5bLGb5JE7jZNmf5V13vIHawIRATzohlF2iWUa9Q=
X-Gm-Gg: AZFdTZf+cAjuBMisgyp4db+YhNJxSPGjyidgOI53XPGKaglQmJjdmYMiv/pmhyp7swj
	AxU4ilFGc8Qh5oPKJMRpb41cRdfKkQVhLIr/l2ZmL/ZvRFKESH2asmi0i88DOsyYQaNbQUQhQyq
	T9ZPY+ejCkuiZaGW//yPeDRFb8qli+S4Tdd0KKTBG2wWDo+TD6CsoD+CHAi4BDa4G+WiQqQcSuo
	/cMo2ZItKfcOpKJXWZHX5+zxWrqFxE6agSFDKjzCVRoepWDOrrqHRnhGjUvpT14hNQBFLWf4jqg
	f7xut6HSgyL6V9z1bzZ6gQjKP1UpnIlZQEiOwf9OVcfRfn3QFSIqlsj+AM/TDo1zIz+FL2Ja+nD
	uXZdFJCtensTMkG8nXSc2BU46A9nX0oZGy/HwzmnKXY3S5bS+dbn7zu0E4QeykdyU5YrmhRe4bX
	x4+Ny/n/TjHB9Bbg==
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr11002592a91.20.1798451956876;
        Mon, 28 Dec 2026 01:59:16 -0800 (PST)
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr11002572a91.20.1798451956274;
        Mon, 28 Dec 2026 01:59:16 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23002004a91.4.2026.12.28.01.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:15 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: [PATCH 0/3] usb: typec: Add wakeup support for pmic-typec
Date: Mon, 28 Dec 2026 15:29:00 +0530
Message-Id: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOQyMmsC/yXMSwrCMBAA0KuUWRtoUmitVxEJYzLqKLZDJvFD6
 d2Nunybt4BSYlLYNQskerDyPFXYTQPhgtOZDMdqcK3rrbODwRj9E29UxGsRmVP2cufg81somO3
 Q2tBj58YRoR6S6MSv378//K3leKWQvyms6wdgF+ILgQAAAA==
X-Change-ID: 20261217-add_wakeup_support_pmic_typec-8701c6a3299a
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451951; l=1686;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=o7tOEUodn7QpIRgkIBVzRonmOAaw65ITmK8riX33PIE=;
 b=uNMF+MK5C/PRhehPaAwpQnPAKBS0uaxbk92SilvgOS/D1XgDg7vmn0tNwtp47e58RWbfiaV0m
 MYLC4b7SnyUDORJc8KL9jBetqm6VA/8qGKmP5Ixf8evtuUNEtEUIW2c
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfXyMxlJbuyq65a
 wgLVWgyZrC0S2mHjfLHuazZv5pBOvHxJCdJcrEQOoFjX0tXKR/Gm0EoWWIOOLDyKmcK14QeCtWO
 +vC6rup/IXTLFPZlxNPc0gf2xgzorLg=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b3232f5 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=5DQnSytGUZgGUODXr0oA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: smqby6A91uevThHX3kuJWCoVulKfKoCQ
X-Proofpoint-ORIG-GUID: smqby6A91uevThHX3kuJWCoVulKfKoCQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX2EIa+GNsgLSS
 HxP7d89lI+3MQX/NQeZKqGv1+UdfmxLfPiCc6tBAW5crgPtBDSOg7tph0K7BNUDEIkWOuL1doA7
 YsrUg3LueT5Xdo6AttPRU2EYKWjHmlpb2us6B546u0zeEDjB30Oi0M6X8DY398LjE5ZpuQORh3A
 pzhIMdHknDDR8rP9pIb/f6/PuqB1q7ZguhpzWgbsJO1zRiBrCkrx+qtTmwYt4GbHRkLJ7cw/0lt
 n5rdAv4RzQeHqMBXKrSI4+zllN3dEg6yH8N8edIcBk5yS9tmQA41bjV++dohKipvw9TLfO2Resn
 TygFmC1o5f9uS5lSejyBfTmVQa52r71z+lEcWMl8Z8SER6tmEkpJIvmpdVkUGb+gnQACVCtJXPE
 zxjDz5LbJXYrIwkJrGabisOAG5Qs9VEQjy2N+R0JW9IaidHTKjkLoys36OGwWD9s76/g16iLmlq
 ng+T/3i9gvbT5iPLt7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280038

This series adds support for waking the system from suspend (s2idle)
on USB Type-C VBUS and cable attach/detach events.

Currently, the Type-C port IRQs on Qualcomm PMICs (vbus-change,
cc-state-change, attach-detach, etc.) are requested but never marked
as wakeup sources, so connecting or disconnecting USB cannot wake the
system from suspend.

This series fixes that by adding a "wakeup-source" devicetree
property for the Type-C port binding, wiring up
device_init_wakeup()/enable_irq_wake() in the pmic-typec driver so
the port IRQs act as wakeup sources when the property is present,
and enabling the property on the Shikra CQS EVK board so the board
can wake on Type-C events.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
Rakesh Kota (3):
      dt-bindings: usb: qcom,pmic-typec: document wakeup-source property
      usb: typec: qcom-pmic-typec: support waking system from USB events
      arm64: dts: qcom: shikra: mark Type-C port as wakeup source

 .../devicetree/bindings/usb/qcom,pmic-typec.yaml   |  5 ++++
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts        |  4 +++
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts        |  4 +++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 18 ++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  2 ++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 32 ++++++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h |  3 ++
 7 files changed, 68 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261217-add_wakeup_support_pmic_typec-8701c6a3299a

Best regards,
--  
Rakesh Kota <rakesh.kota@oss.qualcomm.com>

