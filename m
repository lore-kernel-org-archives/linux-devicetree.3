Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258600;
	b=qLVgEq9hqdkxQfhGk8jfn9LuN0u0GoVNyQ9tNGGtUXain3S/TBjjOa1vP0hxo/1jRoUq
	 L4HHfDsFvFpEoV+CEBtB8FHHYKYO+1eYt4Xkx5rhId7Lq65zb1UoM5YP1T1Ygtci6+PEf
	 fKTOo2NjuogUqcq3m9C8qs4pH6yjJaOTL1wxFExDYFXYhrrrb9CTXBgBunqi4KVl9Coq6
	 AAAKYfk5d+mDWFMcgUz6rQzRKz48nqU5ifDqCXF1R9eypyjcNS7jiC00tT48cetfXhQjM
	 3XXd39NMVN5zpW+HFLdyTMe+JEo+hm5fFd5TnZFbmZuRf9jjxivHNsYHMd0TChk9D/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
	b=QLEyy72HMBnEuLT2h8FTBEGvcESSHB/tsZgGphvqsWIClv6yB7jPkyXVIXWMXH0VtB8H
	 hatg4jwvmdwNe7pLZYFvqzEPjWE+8sQqR98GS2gTwzpIp1uZMMUm8B82w+0MCLm3cTHlC
	 B31jlGJlDpccreWga9ztkx3CHMHnYaY+bU5XRiwZxpEtdx8Mk/+PK8yFORaRNlqUVuo2m
	 G/zIhzPQhxC57HPBrQ4c/Nd2oWNFBx3/z8vE0jWU/p3l/+O0qpSt7v03mlzEn+1R+v/Fl
	 eFY3c1rCI2ZnXYzJlICD+mPBED3GwKSMj+8uusS/5CuFju6IuO1lRlfSQvPlqmryWhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VAj/DsoI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIdGeiMi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865DC606A698
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865DC606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VAj/DsoI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIdGeiMi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkEG63637823
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:29:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=; b=VAj/DsoIjAhLFo2s
	u/2pNdq/O8IB7++qqnzUxjmbHVdkGUwW9CQJtZ90XJ0PO3RyMi0uOZczLzu2g5YD
	AosCClqS0g3P/0ZN+atR8kFYihlZEPxHFKHCfJQ5Ky2CfrNEIF5eaDQ8WOt9LH9v
	v5pPpSbFrDVWvXoIDwtFbi3DPQ4ap5Wh3hhSphrTFSeDkFZfQj/xta4I1EAj5QHB
	rAyNPuBdcZmqrEfr0hZVhWv3o3FZ1CUNc/pFkkVBwJ1VINB5pYaAbdZmttVqdxDp
	wwokvEnYUK5axuUe7Rld7nm4dWHfxrW+M9SPz3/+Gxm7Jix8nyKXPqO8x8WXSGS2
	UUmePA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd996sg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:29:58 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db1419baffso2971529137.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258598; x=1797863398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
        b=SIdGeiMiboXipb6InMty1RsIdLPyp5x0GCr0ksQhhnjGH3at+yloomPumc1Ae2AplG
         P4JpuaueS5SPmQ/wucBgNnhjr7tJGb1ANrlh07c6VoENv85ytESRaa91rHq2TYwaKesL
         FXlRqnCBd0pqaX2JqqAiuEUqPRyq+NyV/uSFZtXDHTzyT/GseMfkImZPU2mSxMPto33B
         xRTBonr9kFZ1stiYSF2WvV/YruCw2Qqf7h4KSw8+HjvHfVgJ0kpSOlhT9j2WtUR4p+GH
         sa2lNRuXvra8ow4KEwb7laJpunVf0rG2w/+P3DEufnGIndE+RVv+xE3jud8WOS8x6hUG
         RHTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258598; x=1797863398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
        b=HZ9YPRiCY1tB7heHsq+Gqe1iSWkTDXFPXQjGGAYUQQqZ5HOLiw7wcsfWYYWoVCmFWM
         +5LsBPDlbExPkIBJDCfaUxixWPG9/qf9gdLIjjjTxyJNq1kiZo4z0eP2bIsnITnDIbxZ
         k3XdIL3qXgTQVmXW3OrUaa9/uYFnAuq2PCPhbVX+N6A/SxIPgXNs9wnYJmTO610hmH5D
         8A6HFtosvX3aDEF61eCS4K6+5XzaHUtBhsf7CPrcU0mVoR2uEYhshaF2p5+6Fl09LLKd
         h2oVE3ERVjdbqo1h+yqpoRgmNYvxuk4mYwSdEkuAkgvSKi93XWSy/o/U3ZPH8RGKnxZR
         7cGg==
X-Forwarded-Encrypted: i=1; AL+hErFfwWEDOu07pPSwZuYABSN61bsJWTdTi+bE1O6aPnT+E3xY6CEcX+v3aqH5gt0T3r9msUkv/B66aFHX@vger.kernel.org
X-Gm-Message-State: AB4q+uH66TM1NzGF2qgh9Yz3WvWM+4M5tDbwCV+A96BLwNnKPE/eCBH5
	2Euz/mDWhB0mtZJm04gaMUaeqlIUQZ2we9IT0AS9KbqLEa+P+mJz/m+w0x/Ljnpe4xbpR9mPZ49
	aEdGiw2jnCmeK1X6XCH0cBC5GyXpVwnfdU32VikDSRUnH6R57f3APER8yB82JS/qNdTjUY5WL
X-Gm-Gg: AZFdTZcBwEKKlLQEOaMgRwuR3za263UmLo7O+1T09gx9gIX4h4ZtmV7q+zD5ZrCffXH
	PHpJOcfXjOIToYctrqcXtc20fxEAGqNXIeTS3wZ0XcunU+oYr1cg+FEQotCOmiEGCEBv3NlJFYz
	d1KCPnxZw/59xhyeMtBemv2HC1PS3GvPxXWZiUOQplrVclhvFclkLnWWXAJdWbd45L3q2xBQ8vj
	ZhEaemym702hYARVgxAbO3jmkSz0Zs+pn0LZHNM/nDVyGOOrbDlLapnNBvd8KuHTucVCXvQ4EKY
	FpgRmB2iqy0zy5oGt1d9EJ5O81v4J/eT7JXqkIyxSzhiiGsEOV2qR7bZz6PDi+aLV78ZHx3V+Xd
	Kvkc4TMBY9wJ8hZgyS5aCGO+KeeOyjTARtMMWPh/4ERNCPvWPcMtLNluRPVxa02P3KmFwHglKb/
	jkdLqoYJjy4chn
X-Received: by 2002:a05:6102:53f3:b0:7db:2e75:9d98 with SMTP id ada2fe7eead31-7db8e196b59mr2890569137.29.1797258597646;
        Mon, 14 Dec 2026 06:29:57 -0800 (PST)
X-Received: by 2002:a05:6102:53f3:b0:7db:2e75:9d98 with SMTP id ada2fe7eead31-7db8e196b59mr2890554137.29.1797258597237;
        Mon, 14 Dec 2026 06:29:57 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm261277765e9.5.2026.12.14.06.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:29:41 +0100
Subject: [PATCH v3 7/7] arm64: dts: qcom: add devicetree for the Seca Ride
 Embedded board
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
Message-Id: <20261214-seca-base-dts-v3-7-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
In-Reply-To: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5358;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh2hcEJfgkZ2T/b8kUQJ2iPkjfk5qJIeW0NZNZlln5k=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH/1W2ep5djcFs8tJxVGqB82YecOw55WFex0DD
 UmUQpEJmqKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax/9VgAKCRAFnS7L/zaE
 w5x6D/90HOXr4WYezQJT4sQN8dkjmugDj0WLdDgJ8aoRgrWhSf9IfcJpYf15m+czNxb4VUhTK0w
 lQXdjVvgCX0QdJNhXYdQG1utRxLsFe+szxJdTPkKsIAY21TcThxm+VRkWR3KkubphvPzVXCT37p
 wBe6C6MTgWZMZLrY2zEwNTcY+SZStynURRqe7kw1HhAcFu/vrOyCOkOc4ehzaI7cxykZiGW74d1
 LQdKm1vJ91mUljz7j2YZcbMpeuAgVBNmaeMOMSDAUc5Jar1Sd1J6bl69AKBMhUPbANbU2E3m7hU
 cdri0IOgHo4rMH85XPH7I9vsTrbFlDk5ygLMoi4/9P6KLvb+xxpGw/2L76ahJjbBpYEPxhoqwzX
 iOz8RCVBMLhZK/oBr5Aq4ClF3rZFAelXbg6qk71dTJFJCPFdO9GwN3VXty33KOH9uKq9dTlxRjc
 B92drfJVN/adZU91yudUYCmeaXhzosn6E1E2hWuUq4vle6fCRKyr6m6nVw8yMjXt7EQLJm/7BYv
 e20zFRMV3c2mhL2ADc/zwSUbxCrys/v57bWXQ35I0kylYMOTqyGcALuV0crIY4JP3UUN9vFYHir
 7pzNUtXhA8IvXEEbOTkOSwiq+y0iMEUPJiF37vsss1PTEJd/Btc6kAK7Sbjjt9dnW1G/oM2rwzx
 NDJFfac+25hXgjw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1ffd66 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=pEJ3OFsa-j-fOqePj1EA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: yXxUQ4P6gq7obHrI0VzLIvdYMTuAdq5Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfXwoutxfsCEogD
 eY2wK31lj6kgQUeOePFmWK3rDMWl+iBaWWenAQTS4QMvFcItLjgv/iVrQxhCKHGuM9XJOFAXIN3
 WjvIOy1UrvXOCv2pno0d9jHuLOM/KEJcocauGWwUaEMflQrQ9J5hvg1nzD8aDPvVbeByNNdVOhn
 c9+9nbyIUBNKu20Bl/ZzzQln9kfagzx0gnKtNYPDGerq9yaLplY7yBGQf2sfR/WY2xJS6spz4PE
 fhd8ko+i7FGWfkKxsa5+kQrgcC6SLnbXVbJJIDH+vEBl4k2mMEOlP0jRP73UEkKKOFOGQAZpai/
 4Vi3lzSWpOyYvbyrRIjky16dc/IWnUxBBDcJiHALZ3pPjHyluxUsi/9xee+eMnmlEtqGwcBDzgu
 HjlsJKbyt++Rip3WFdvq8gztTl789pnzFfvvMU5gcZZ/yRUVh8Jda6WWHw1nOpqxAk5AtSDa8w4
 SRbJU0mLopcyH1obQCg==
X-Proofpoint-ORIG-GUID: yXxUQ4P6gq7obHrI0VzLIvdYMTuAdq5Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX9r98mkn+IwhC
 vIOcbtrAWvUQu+n4k+34katC0mbfBD6wWN5z5JCo2kkKOxUCyJR4cO/5hyV/V/rcgUbgw9nqtJJ
 JTrk66zGrFCau4jRJJvrQFEy2APuFgU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140057

Add the initial device tree for the Seca Ride Embedded board, the
non-SCMI variant of the Seca Automotive Ride board.

Enable the debug UART, UFS storage and describe the board regulators
supplied by the on-board PMICs.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile               |   1 +
 arch/arm64/boot/dts/qcom/seca-ride-embedded.dts | 163 ++++++++++++++++++++++++
 2 files changed, 164 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 994b8464ec64c7c92ae11e2b59fad9b07ecd7f43..a6ead942dcd5e5505bbe72832669d0b1581a24f8 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -433,6 +433,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-lenovo-yoga-c630.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-samsung-w737.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdx75-idp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride-embedded.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
diff --git a/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
new file mode 100644
index 0000000000000000000000000000000000000000..7faeeb2eecb736bd3733c77ce84fcf83f4f28b36
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
@@ -0,0 +1,163 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+
+#include "seca-embedded.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. Seca RIDE";
+	compatible = "qcom,sa8787p-ride-embedded", "qcom,seca";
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
+		xo_board: xo-board-clk {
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
+
+		bi_tcxo_div2: bi-tcxo-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+
+		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK_A>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+	};
+
+	vreg_px11_1p25: regulator-px11-1p25 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_px11_1p25";
+		regulator-min-microvolt = <1250000>;
+		regulator-max-microvolt = <1250000>;
+		regulator-always-on;
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pmau0102-rpmh-regulators";
+		qcom,pmic-id = "H_E0";
+
+		vreg_l1h_0p9: ldo1 {
+			regulator-name = "vreg_l1h_0p9";
+			regulator-min-microvolt = <904000>;
+			regulator-max-microvolt = <904000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2h_1p2: ldo2 {
+			regulator-name = "vreg_l2h_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pmau0102-rpmh-regulators";
+		qcom,pmic-id = "I_E0";
+
+		vreg_l1i_0p9: ldo1 {
+			regulator-name = "vreg_l1i_0p9";
+			regulator-min-microvolt = <912000>;
+			regulator-max-microvolt = <912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2i_1p2: ldo2 {
+			regulator-name = "vreg_l2i_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3i_2p5: ldo3 {
+			regulator-name = "vreg_l3i_2p5";
+			regulator-min-microvolt = <2504000>;
+			regulator-max-microvolt = <2504000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+};
+
+&i2c18 {
+	status = "okay";
+};
+
+&qupv3_2 {
+	firmware-name = "qcom/seca/qupv3fw.elf";
+
+	status = "okay";
+};
+
+&spi16 {
+	status = "okay";
+};
+
+&tcsrcc {
+	vdda-qref-1p2-supply = <&vreg_px11_1p25>;
+	vdda-qref0-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref1-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref2-0p9-supply = <&vreg_l1h_0p9>;
+};
+
+&uart15 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 181 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l3i_2p5>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l2i_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l1i_0p9>;
+	vdda-pll-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};

-- 
2.47.3

