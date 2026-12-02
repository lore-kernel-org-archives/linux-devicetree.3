Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226955;
	b=zVMIU4995KVbOpQJk7z8rYvqf9+A+ZjD9qNlQnw0PSGnPuiR1e67mEAbmNSXrYJGDy6b
	 qP0pRTe1l9ZxaP9qSpaF5c/Z4KFVa9PMrOIszeE6Gqri4SGzlo5ofG51TIItlrwaqKtxn
	 POI48ML4Y3n8Xaz5gLxnNC5bw3Qo9iidx4kotI9cUkr5rpU5BixxG5NGiseo98coK6JY9
	 Quq+1mcoRdQpIM0qlZm/PqFsyP1B5/cK3MHSjUhU5ZjAF6Bridcqv1+JBSXSKUZDWwht/
	 DORNQY3pXOonV0jjAh9Az3rnMwNrYPc/YpyQQlC7KWKa6LRyJvDcdraFRhsoVgDAPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lsO3fdumaTxRj6lwUW5GNXACq/NraSXQVBOdKLNQ+t8=;
	b=Tk7GAGezCC/ajOSPH74GHaD+MVzBAnBVrWEMT7ajoqRNIfEVY1XPf1fEDlsVZU872Gfw
	 UJ05Ap3XJ6NT5lA7VhV9liTGoOo1J+GbWTMX2c5vciGuf4x7Txg9ZTl1yUYKlQf8Dedlj
	 T2oztK+abt1IiEcsVJ6nWCezu/69l6Hyd1yKIbYk9ZCmUY0ltgBWc/+ZvBtDzF3DdJr3q
	 AAqAhKe5Wb//YPjwyC/gC9fz+UVgCsbWUhvv8ZRIA5ECjMXcr3wZkN8xdi53vpFBvy+wN
	 vm68JzoTYtVqIIJBBsE1MFie6jNjk+8SjxyTDUCfYVAwtJz3TJto4IV/dwRiq3qUpEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHXpNOcK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1oq5kWh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8063606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8063606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHXpNOcK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1oq5kWh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQGun3230088
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 15:55:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lsO3fdumaTxRj6lwUW5GNXACq/NraSXQVBOdKLNQ+t8=; b=YHXpNOcKuy1OMHzA
	exDddPpox3beXeLIk28R2w0PGgHFFnvJurU4nSzVNtRGmKtjiX1TT1gZmIHYqaBT
	oqO8D7o+YGTV24st0nYZDFzsH1GXkFE8HUAJf+4y5XIZDLspb0c9FYdZDx6hZn1b
	haBAW7Lr/+c8tL8Swmf33AZAeuvC9xgwfbVJ1dQDFm1KMAPh3s+QFYzCttnbDbDD
	bOm5s8cWQWJ4RXen0O03HahLM3GftYvbYycB9nnPT0ImixgWOOgS+5O2SVop0Un3
	piLODGkVYoFOtyJFJ2wE9QfQhWMi6Pb9kSDx7AWiIUyTOWYY5vs6ogUHVJ/7q0yG
	9lCIEQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3knu0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:55:53 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso19521056eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226953; x=1796831753; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsO3fdumaTxRj6lwUW5GNXACq/NraSXQVBOdKLNQ+t8=;
        b=c1oq5kWhg2J6nbcy08TeHHcQpNOPdLitp0RlG61XuOeW36yKGyHYRx/XvjsFFDcd1t
         cUEZCsQvrYZ82grnaA3ynoQPFmdkILsj8/GMuHmSlNLAamGvQahC49avw99qFy43v0vg
         HaAaYuirT2cf3QxgMtR2cYOVUj/S3pmM28YLD5skplV0r520ySxIzpw+BG71WF8weBaU
         nDt+lwnrZC0D1At26TylnxkYOiec+aiKHUezZil8VVjL2PllYHX+Te5cL/oEZstkypHE
         kX/53Y8HkPPwLfYW7vWQ8KKzCDaODs6KWQnCgoFjn/266S0lfEv9zFDAr3ug7pxvuD7c
         ct7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226953; x=1796831753;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lsO3fdumaTxRj6lwUW5GNXACq/NraSXQVBOdKLNQ+t8=;
        b=hzIFH7b2Hhm1nifjA9+uFSUhvY1f9ZnG2nMhvne5FC6BLA7Tcg92qrl/bvYVlRNeuO
         DNTlPEuHLH8S86Cw8zAJyfGdxpOT2T65ckq1TGiqaMp8lC1phaBJ9usLcwYxa3ok1L/4
         7Am/bJzxlDlH1TelNV9T9pJfaQTcC5NcQ7ZWghtOFnVJE54zcKTnoWDDcky2+IY3At7N
         KBQ1tRUIZ+uwHSyIOaelTajqPQhznSp2vzKKvK9Rc5PqWyYzp1OeUCfv3eNMxvgFCgux
         h4NQaJXXmtdBbjL68MsMFQB/laA/Cuh3MN9st2SRgImVfKSNPKeYPWzqZtMV4OkthKu+
         aYRw==
X-Forwarded-Encrypted: i=1; AL+hErHAGvwPjAUNeyWy+ZaRB0wkPpEyaZZJ+alWjA+K7wtH577h0RkdoTey3VCOQjyr06wW2hRYxMD3q7DR@vger.kernel.org
X-Gm-Message-State: APuU4Z+aSMU8jyUKdZPLT1yISuNw/z1y1M0uFKeCLd9C3z9SSKqJuboW
	kJvx9Xhqk9TNlY8NYo+O0CRgStyUEhvsnt7dHZsYMipq6jb70coSpafAqzB+QKaezJHQTd8R+EH
	yIDpQioy9mp6SrHPuQB6/e/cfEeWQTB1zpQRs2fZlizHfj1hLzChl8AhCAE1MTO5N
X-Gm-Gg: AZFdTZdPXmE30EDa3d0Ar4TwyYwN3uZUg5s6ZV9bIqZLbj+I+h/7k6LUTN79LfVzRu4
	5d3GXwMyALg6MO9N4JxjJSO1mzClotKax/roxOhk2dclYO22pa+qhDssS0yBPCXtemtAzuwvY9r
	oA4OwM9qqBPBU9InOFILiibhhlZF/07uY7LFKXg7ndoVBwBq71SueUoBhLwg/p1IVE/npNilmYp
	QxuSfOTYduY7UcPw+oMoudCjEAByMqY6XVmHq2xjUF1DMVDq8N6CVzJgGo2xwvDm+mA4nCNBWl2
	dTilRZ3IQ42vq92dbd8Ixwtr3ylCRQ4NwU5sKaSnbE/jixOfWnPNY4CrlsrXnFVzJJ1r62xV99g
	2FE9jfVB4bR7Z/nSzGj6jCiybFlXBOHWnSLZPhY6dPCzFi8N5kHFGcMd8SbXZUYJX0ICPKEBZfU
	WcW30Y
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42224988eec.13.1796226952561;
        Wed, 02 Dec 2026 07:55:52 -0800 (PST)
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42224956eec.13.1796226952011;
        Wed, 02 Dec 2026 07:55:52 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62387792eec.4.2026.12.02.07.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:51 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 21:25:39 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: hawi: Reserve hypervisor-owned
 memory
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
Message-Id: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-1-c8c894a2ef68@oss.qualcomm.com>
References: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226940; l=1244;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=PE1DYvtAcn/zVDZy30Oa1JxauGN/C8NCmlEaIyQiqO8=;
 b=gLqQpxMSlt8KE/Mfnx6jR+Fa1a8wC77phHlXgDyAH/CRIe0Zd0nL5jEU4d0pdK/oiMGVP2+Dl
 Rm+C+/MtpAzDUXO6P/KwlxBEY8PkvkVatrlE0pCK6HvT1g+RxGNY1ke
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b103f89 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=9tXKDPN7LTZH6VmE1X8A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: oocfZsPYakKH3O5cZU3qsy4WLHMy-ud_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX2iXg1vQCf2oG
 q6zr/RcgtNXXEIvgIFcDyPBAX2Ks89OuCrVG3+cpDwE+ZWLxuIp1oZlqpZMCQ5j/h/Meqe0DkNE
 1F7i4EbhteGnWiOmDOaPSfm/lDQKI58=
X-Proofpoint-ORIG-GUID: oocfZsPYakKH3O5cZU3qsy4WLHMy-ud_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX0exQVAoVrlRE
 gcxkHl/QSl+6EXJNz/1R3xDPK+sEv3QKSXVL6XTXO6E00glRt/XDQ9kvHss9JBFxEqmBcxh6tM2
 Ts0cg1WifsQzY7ycEJkJZLerg7e2cfbbbfP86pheVBgqOA6UDiXGsOiLuFZWAssRHNz6EsgXSrf
 A8NoGTZLGm35cbDUPrmIcsBsxotrPIClBwJtHUKaOQnZakhAg5VxtdsKbUVRvBP2n2ID64R8RVh
 VNdaijBsJgQxnz+8RwmtAd7u7nNc/O1LSbO8YdjbV8kcYT7/Vux8AsiUV3TMoQLNsZf7AssTQpl
 gnu7tExRxuUfrKj207jVMPJpBsLO4EArA93Tt8PEeuYZ2rSYGUVA0m8pznd/GN/VFG/JmAG1ty2
 ZeqNYjJpVLFxR2UdntC/6FPfMDGRcuE1TiNeEorDLMV4Atr+Tsk76rgOxUpn80woBIX8s/MWoo/
 nkbfYWdsNGWntobJQjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

Qualcomm Hawi MTP is susceptible to a synchronous external abort
(ESR=0x96000010) during early boot while fdt_scan_reserved_mem() is
zeroing its reserved memory metadata. This fault is caused by the kernel
inadvertently accessing hypervisor-owned memory that is not properly
marked as reserved.

Add the missing no-map reserved-memory regions.

Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf74a1471a8cd25102f777aeae32000..35c15268985beee5048edcaa28a145af8ffb4806 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -320,6 +320,16 @@ reserved-memory {
 		#size-cells = <2>;
 		ranges;
 
+		gunyah_hyp_mem: gunyah-hyp@80000000 {
+			reg = <0x0 0x80000000 0x0 0xe00000>;
+			no-map;
+		};
+
+		cpusys_vm_mem: cpusys-vm-mem@80e00000 {
+			reg = <0x0 0x80e00000 0x0 0x400000>;
+			no-map;
+		};
+
 		cpucp_slc_mem_sub: cpucp@81230000 {
 			reg = <0x0 0x81230000 0x0 0x1000>;
 			no-map;

-- 
2.34.1

