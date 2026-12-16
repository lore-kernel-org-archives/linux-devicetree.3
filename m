Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429219;
	b=BublDjAYRFcOl5yr8KL6R9t8cU+VadckmQYYxa7rNeyw0RlpSIKH5WDrh12eNNBUde0E
	 ssy7U5upXR3mgxIwj4SJ0iA4avBNlXbw58rJmwccg3gIGsa9C0aWPNa21heeNRNzzIb7y
	 v8ukf3AcMirSfG0EqzSP6I3iPiryP2fkezNlZDXaXERjoPrD6CkkJVnWMhyxpL9blkInN
	 8+dBIioSPO0F8eHj1Ar8TUxsPCR8/yFH6s6XA9wUR+nyUc5wqRBnV1o0eJlN/0JOOHVKH
	 vF8HsrxY8qMse7bByV+hPOgKBEEuz9/gki1CzFilYlaVvDnZPVyOGLyZ2ZP8F0Xi7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
	b=RW1wDvGjlKiSDB6y75cvFTNPXdeiYa3TqnEr9CKma0XqVSldzLH8b8BD1FiV2h4WmMFH
	 XY1H7RLhKP03jy3ndqRZCl2fzsZKas0aLGhCSCkT/PJ5bPWRwfESunok5W0YoWL7pbthD
	 VisiALYDnbW1HTucAlMwMYSY9EiQGl8lN/W9Fus+zs8sdNZ7xYY+xQIuLo5zMSvm1waiV
	 AiwF/9RlC8vdKoX7GNt5ub6P7bMDOTMFjL8xDHTGOdzFih9ixXSXsaZ5TEJ7ePgklvT/v
	 T9n/5l5szsBLKTBmgwK52s7CcbaqMFVB4D1b/k4rCH77vTKhSydeEL/0F/GQ9nGES8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkYKFInc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JNSOOd3h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29451606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29451606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkYKFInc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JNSOOd3h
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6iI3380538
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=; b=MkYKFInc/pyc0c19
	0PaD/sGTP3/NkGNJw8tQSpOZLtO/fh6nBHp9uustCTKJyxNJkZC9FvxXJxcXdz0Y
	26cMRkXBL1tukfu3itRgbT1IDwzS8wKsO/S8sYCDgHdPeiSn5Y/HGANNsrDZT0wp
	4QjylfDbRA4/WojZA+nK6xNukGpz5Do8YswyIIOLSRdN9nlF9BpLD807QlHNbV3p
	05ZX8aQi0NhmueKWHckbdie58e5qbrKtz3o/b1ecxPZJbV7lFrpVRguORtj+guoR
	Ga5dTXCNzwX42pJP1vwWX0fyezAnlY27YzxEZ3r08F82yFOKuHRCyjyXlstTd6gH
	GwAlGA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9cpq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:38 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55bb7f70b06so717381cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429217; x=1798034017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
        b=JNSOOd3hOP0MBVACo8GBdkQXC+QDNj5pWIBU752od6ZaDkq7gfMzjhxERagKVSJs5p
         ImUXktHLaIR8jt8IoYjJ/82542IyQ7EpR+5oRlmv7vOkh2NdrM1+1UArN+fBsf1MBjPZ
         A7jZatADE587TH3s2hEdOnmEl8saMvpHL60xbOaZc3l++OL8cdfERJqGN7FTgbnV+hr6
         OqE8fDcXVMo3J+yHuGmuEUQ2moisWn8UjWySAHl4tnzSsN5BvyUfRrHgDMBfbtNQAd/V
         PdDO74KGWT5OA/6sk6xvyeaXyowMUYY2o8v3IBvsyQXyq+Pb/yilBysQATIRKMQRmAiP
         rsxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429217; x=1798034017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
        b=puavM4Siobt0RRcCSHjb5dGSmifj1lA5Dkw41wq/4K43FjYNMjXF9+UNWCfdILK6kU
         C8vIZVHi//2m2wtzXjwhhc1x/NxhkP2OazmmwMUCO/UnReS7jCN2RZRT2ZsQWDXD+cTj
         fJXdij0aOs9d1qWl75uatzkOJfoune+t8FmHuWvEbLbB1eLfgbcyolnYFMs0iC3OgHzO
         tftSepXWzIznzs4j/pwHb4nHNGWqOhosgV+1jrnwkrSyajL+IH6sXtWvNAz8op0KLwgR
         /Qw93iBTUjjXhV+6J2sFbmxQBOBZUWoxt1/n9+O3tCiFRXl6Xm7zVZI+FBjzyU8meNbB
         2qOQ==
X-Forwarded-Encrypted: i=1; AL+hErHQOtd6T1hqKQHucUJYWhKncwO4ZFwHm9jGU4B9Stf4b7I58rKrtHMCNtDe2au+mqgmKIA6Jbl9fvP1@vger.kernel.org
X-Gm-Message-State: AB4q+uHRSd7kLrbuylOVNEY31Do/PT2f1Pw+LgcD9/bcAaFTf4NYHI9l
	ozEGbY9EM/w3PxpkNlyUltCTQQYWOfeAabwhOByKkQ1Ro1OAqEkdWXn5dRpCFWGfEuF0SLbDQpb
	c/GniO5ZXBwa9SWIow4K3WqVpVMdF241vr4Enf9ohRlnYK2EazUF/MELv9IawspVy
X-Gm-Gg: AZFdTZeZBVRiExWBRypZaIEmHjBxPIn1SjlZ5IsWjz6SRq7SWBEZXe2wJKKrI3lmWyz
	tTM9RYBs4AeSA8oIjwzhUiRZvbRAOtuzNmC15cxhSZ4cESMRCI+59gi/6xhKl06jht1FDQ2Zbty
	mncfBuVHCMezZ9RI/zPbMZ+UuaazV2VVtiEZ3YTZz0TfDmvsL7hAdb9RNHqcjmgEWhFpva28K0n
	CV+QEGAHATz2nZRz1pJRZZNzTL5hu72Ks1yqNoqIEqhGj3h6IhDrf67xsRX/g1aw2AMII2UU/Op
	mM6OZEe286+xAnUO6zOcFnOc5nx1a7gYvzgFzO464he9Q2FcTkLQ1/Dd1XS0NHjVZk/0M+U8MoD
	BXJhSC16XuqSB3XsXmA8UqbpHUIkYV8FEoupLACrzQyvezQoGv1d/pz6bsX4KPINQpkLb99NXbT
	wrm/W+9CkJ/e3aFkAcGurWw7FdKzDSO0sgHnmnkUWitemebjmbyHHhA4dH1JETkwKrL/rI3YLr4
	Q==
X-Received: by 2002:a05:622a:1e92:b0:536:18c0:ab9c with SMTP id d75a77b69052e-56048dd1f9dmr176571cf.43.1797429217413;
        Wed, 16 Dec 2026 05:53:37 -0800 (PST)
X-Received: by 2002:a05:622a:1e92:b0:536:18c0:ab9c with SMTP id d75a77b69052e-56048dd1f9dmr175911cf.43.1797429216703;
        Wed, 16 Dec 2026 05:53:36 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:35 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:53:13 +0100
Subject: [PATCH v4 5/7] arm64: dts: qcom: add devicetree for the Seca Ride
 board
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
Message-Id: <20261216-seca-base-dts-v4-5-2a286681f848@oss.qualcomm.com>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
In-Reply-To: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2550;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=/hCkwb8s2/tgeSHDmBL7MEynlzCliVwqFzBMvx/ghcM=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfTPt0WN/nXgqZ5AVdHClmONX/WfYfN9AwlO
 MB23VZdYE+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0wAKCRAFnS7L/zaE
 w5UjEAC7CqOSeTQGEjlE9JlU5riO4kGSznvgOIPCEo6C4VzSjgYBE8RDAXavzjNTLXs4buRlxaD
 aXuSJf7iPAzjtvImX2Ysy2sP8U9cnF1MBzIi+lAVWm5WbeSZdL9VE6x2q0V1bTI+oucJXXhfr5Z
 81YhpETc/w8DXjQBYF6b4SSKlrv+5u2KBENLC4L7koAQqH+VTmBC0P8AfQd4Nf28Vg9KH5tSCIX
 FGenoHppyYQ9swWymDTU+uEncJwzE0jjFYbMFWkojPvyI+yq8AlpZWwHFowJLL700Vzdp4BbCc3
 gv6P+8Pt721TKFcYYQQtvUNvpDigKQJxodBd64aS6eA7Z+yroLASz//6AIdTz9xWFL0ht188Y5A
 9OseJucUtoiknQE754OdtzO6i9MTgr3XfZL3JPIxvNGidY3iYATmCjoadI5KM+bdIlzYgiZfMKn
 v4hSlorR6evWAEFKhyjOK1y4nj5wXRqO5ICBPtAZuBf4vfK1Sp7mhUMsrAP04D+aoooVYMb5MKG
 NVSbwvBdM3m3WzkiVzDRF2M5weqUV4zhh9EcF6zeRMeCMZghuxmr9g9bDNR+dzsqIAEBe3iohVD
 S9OME5Hekd2Yn0HTG6Dg7LxaaDqKazQnaCjdIPnWRkPQbTsyjyRaMSYwKIwOuwFlLC1gtrBp9kf
 Jmox/fw00DTVlrw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2297e2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=38vRfsrft_IH3SeDPnYA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: A3sba-orAf1IIfS0hXlvUw-D4uytEL_u
X-Proofpoint-GUID: A3sba-orAf1IIfS0hXlvUw-D4uytEL_u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX/g8b8USRCDAZ
 j++xH3pTFU/aaah/GhzRhoq76BvBH2IvNaQPxM6QrohymYi38QYv5Aytyv+OW8YWhcfYfVmavgd
 EBgHcQZUWOuCO5xUsTT5ISZ5PnSgIQA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX4WkYBMVSOM14
 hALoOU6F7bltNT5rLCdIr3+ak2JLsE7pJVvaPG/Dm6MwqJPfmB8FA2XLMlw/byjuNgr7i0sR7lJ
 km2X4LFwCAhhX0DXfNdZVAWdJi3QP1M702P7nuzDVRN7tiXRu95M57ewzKOQu18d9Xhe9CWret3
 x0S4V0ddnTG1lpJVYIxESgS0tiDM5K+sD5ijfh1aZi/LqPiEENNOZX9JUE0Bfon5KogBjJav3IU
 Mio/h2AG0JoREEzNeBMn6J0FqQPv9iRo47JVYW1C66CgJPSpHUr9Dxka8wMnfunySnbeuW3lGZU
 KxIukMFTEMSMxeaSubmH94LTXyQCnvV8V+HNXRXgIfGvTrB8mzZ0Q1RFH2Ql5SZio5kI5klBkvt
 JE5kPJRQecvYNjlSxtqOIfJqZ0PWQjLUlNmddQCegb9H3sRvLqhjNL2SJyv2a9Ip2ddYZYMJtEN
 M9kI8H31THY/F9h90dg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add initial devicetree for the Seca Ride board, built on the Seca GearVM
variant. Configure UART15 as the primary console and enable I2C18, SPI16
and UFS storage.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile      |  1 +
 arch/arm64/boot/dts/qcom/seca-ride.dts | 69 ++++++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..994b8464ec64c7c92ae11e2b59fad9b07ecd7f43 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -432,6 +432,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-huawei-matebook-e-2019.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-lenovo-yoga-c630.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-samsung-w737.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdx75-idp.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
diff --git a/arch/arm64/boot/dts/qcom/seca-ride.dts b/arch/arm64/boot/dts/qcom/seca-ride.dts
new file mode 100644
index 0000000000000000000000000000000000000000..2a7d85a44d392c6969bd59d99f567c443e70cd3d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/seca-ride.dts
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include "seca-gearvm.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. Seca RIDE";
+	compatible = "qcom,sa8787p-ride", "qcom,seca";
+
+	aliases {
+		i2c18 = &i2c18;
+		serial0 = &uart15;
+		spi16 = &spi16;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	clocks {
+		xo-board-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <38400000>;
+			#clock-cells = <0>;
+		};
+
+		sleep_clk: sleep-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <32000>;
+			#clock-cells = <0>;
+		};
+	};
+};
+
+&i2c18 {
+	status = "okay";
+};
+
+&scmi3 {
+	status = "okay";
+};
+
+&scmi9 {
+	status = "okay";
+};
+
+&scmi10 {
+	status = "okay";
+};
+
+&scmi11 {
+	status = "okay";
+};
+
+&spi16 {
+	status = "okay";
+};
+
+&uart15 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	status = "okay";
+};

-- 
2.47.3

