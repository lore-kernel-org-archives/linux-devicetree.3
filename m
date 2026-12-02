Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226961;
	b=VOhD8eJ5MzkE1bh/wXra1MXFgV0SNacPzT0AK6/Z9PvIYClzfRM3UWtXRSB9FhofwVYC
	 Fyz9FkdJEBL39CR4hMG+M8uyRgQ+SY6N22J8gh3Fv5FHYwVUIqqM3fCY+01keGH9PB8G6
	 YBhW0lh+a+7UGmWDsI2I4zprdbQ2s9bQIlFUlYd23aWriVKn7fYDBzsJ54wBUMB46/nYZ
	 oDQnAEiIPjsZ4bqm4NP9ZWdIGfLpAg0bwNnJNOtcoeaInv8i9ovhYHGZeZv78PkHzUMHe
	 syJsjljxe47AAYweLPnAT+4kXhgCess1AQ+JELk8CvdHELpI84ElAEvOP5qfnLt+BgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/YAVCBgOiUFf/pBlU/uGJ4hrU2iJL+ZSKYx3y7iyXh0=;
	b=sDsfenEdJE4jZFK4OC5IX2u3qq5Fa49YU6kTESbWgirPjj3xAaQD8aIb5LWQP/P3sjVx
	 I9VcNYXhFwywcMFH9DVtkScUpT8v9lOWzJer0KFEkTJw24rv/RVG78RSZMOLo06ARvnE4
	 U75Ib79TYI74ZLhpcfxF4WcNH+JWUYUUcLqBe+ghsEti5H6896Pi+RDIlmLEpT5MS9wbI
	 eojmOJP0r8d5+PC+E+BoV1sd8QukqHKTq2iqk9IuUYxXU+do+xU4jTMjbty0+vv9kKJUi
	 p/a8h9AYWU2/8RbjnLP/d+3IpAmPGSymn3prd1RIKFYneO4KA/3ZGWBy3+ef6DpUSEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YtgymoMP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YgPDTvbm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA52606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA52606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YtgymoMP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YgPDTvbm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQfWF2604779
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 15:55:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/YAVCBgOiUFf/pBlU/uGJ4hrU2iJL+ZSKYx3y7iyXh0=; b=YtgymoMPtT1b6pYk
	HiytlD5Kf8MH+U0E5M42CWs/Qt8oIuqNn7jyo7qJ2IqfBL/tdXm7AqfCBmRPSiii
	D2qFO3APudi0Rvn2v8OkvB6g3pLVIEWIVyCfAlJ5lbrLnYdjzOiLQU8NReHxQLyp
	Jd2+bIehQRGVKBPQByN5usFu8EG+nF6ZV+mOV6LeV2KAaXyJEQ6yEfNwdtNLTfrL
	Lp/AZFPwA80y3N9CzYWzLpFKsLObXPjZiE3WINfaZE/6UsujSYYUZLgrjvWYnOY7
	YSrKIIS8GUE8jEE/LOG/6HFjfv/HxT6bY0uUZCFgejBbZI3sbrcKavGgt1MEOiK9
	EIAd2Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56h5gb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:55:59 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so14980491eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226958; x=1796831758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YAVCBgOiUFf/pBlU/uGJ4hrU2iJL+ZSKYx3y7iyXh0=;
        b=YgPDTvbm1uZu8FG0R/RoHZolbpG5WUPBWAk6/1i+bHQz7Y0LjekdEUBRoXdT0Ma/M4
         Kv3NrdC7LT0kOvMkTQeIaabyki3U8z/1RBD5cP6WpnnTu2YKSiMUoXqgW6oHMEzFMKT1
         kG8afd1eZVOrmGO4GnAQuWIhs2hvfgIOq3k3uFayTULi/+aCVosRblQbo+LzBpxN6Y71
         c2x/mZOo7/zuSOdIKA1Qpu7gMSDz5T/D6xIKaLb1nao3NTWl/+2I9daHkB++t8fqr7WH
         l+buZ5bvCO7RuCOs5XMpmytjcrIMchDMyiTJkmfB9bJ0weuLAR6oZpFMJS0mMeiU4Eks
         Ij2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226958; x=1796831758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/YAVCBgOiUFf/pBlU/uGJ4hrU2iJL+ZSKYx3y7iyXh0=;
        b=AqKAkc2CSPwdMOH7OtehUV66Ckv5wlfHMKASxm25mOx/yDBLIfX5UiPm+fJ0YoeGIv
         dl+p+VoBZhD3OtoBE9kDMLJstXwVw33fS6Fkq0ohWfHUYis/cJoDSDaGKriIZZRfZNA8
         4Yjupt0qaY+T8WT3TfhqZg5TWyPdSOdikwNH26ApylFIe0DkCu3h7uplAFsqA5irBH0A
         53CabJnJ3Yne5EmTsKgDvMeicGFw5Vz8p1rMPXDfv22oFZ8MBwmmLBjZ1UuoZQvwb56l
         XizFc4r8AEKc2uCr0OuZcCbLOr52AJEWu+U6DEzkZEA/9yMjfseBPMp6oqw8dqvx8sdd
         ooxg==
X-Forwarded-Encrypted: i=1; AL+hErE2yvXX76/mq8unBgnQou3MuedrzInGS8lgfRzn5XQ8iehgnP9ZFvIagQHzv0w5NN2wauaQMEUVbGDa@vger.kernel.org
X-Gm-Message-State: APuU4Z/jyJfOtWf0LRLLmQvjFOXdD4fMo2M8yqAHRr1+1a7gKsa5huB5
	BhUewaEspenAETMYwyw5aF5Qf3q5FdHQS3pSvF2uS3GHAMvh/QXEjTyJRWNB6sHALKXTxqX5si7
	MgM3MGpxPV5HKkh+s+zMEeBNGzjNTlfJzG5gfkJn6xRBnkUezfTwnWyUg6ZknXASD
X-Gm-Gg: AZFdTZe4jkZ/LwDuyA/ms/iYMU/4YubeUGtD7w0YnWYvBN2qFXU5VHdOPz2neUjx9G5
	8H/lt+Hxn7Wbpl/TJje6xrOQzI2No4WNIarLNoElZWqP1zbGUrUnIEyMRbEaWISpXHA0ofinA8H
	sBY1ZXrTaFMRkZFGsoLmOJ+qpCO/K1IPKajgfx+U4RIMw3DVchpJ0p2Ih2uPSirWXwTZk4hjhoF
	FGNuta3qSj/UosWNoYrc07i9eA49pItbDvnvQEdJ5ioOC2a7xNAtmGEDRU+FpP2RyGgeIpYqGyi
	cV157tJM4JafhUXM13x9gqu5l/iZKuI9eNkYheOLTg6dbvSUCpV6DogRljvf45zvexEhI7P3Gbi
	la2dAULakI4eynY4KjbAEy0I38hxaaUOGY3N8sGx9MlK1wooQKD+llfrcdpn53HYH+J9/wD31Z1
	tlZN3x
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr31044029eec.18.1796226958343;
        Wed, 02 Dec 2026 07:55:58 -0800 (PST)
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr31043991eec.18.1796226957762;
        Wed, 02 Dec 2026 07:55:57 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62387792eec.4.2026.12.02.07.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:57 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 21:25:40 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: maili: Reserve hypervisor-owned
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
Message-Id: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-2-c8c894a2ef68@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226940; l=1251;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=1wVFpl/MYQXHUhkYGtkK0Fa0xz5bsM8wOSnrKbh2Ruk=;
 b=0kTkJyvNqAAYnB6+Ob7Utigk/PQ4LrgG3FNnQU84Cxx1ql9sg+7juvH5IkddfGWcaRYvZxtLa
 vOBdj68CJqBAd0IixUHpvSKpsF6+vC/5B83lhMhpKICfLhf8gHxx3pU
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfXw+mgj2kwODTk
 2y3jxdIxjDe/9u9Qj3X1pUF7OJAECPWFHmgPrKsiDywrfQCGWkIwFfGhq7fzXCxyAK6kXEDKdnr
 HcrWn+Ku4949GWlrW2UpG91NrMovMQxgzMmmSuiPHaQUW6Q01nZepHiwcfqPeXbTnopccDxu+vu
 xBnbWUUCM8kxyLj38JtW1VIZBHnXsFW0+aZSIqLMEDQAjn5TOpSLYqerbyaQbwcvxx0mRzXm5Ft
 BNBk32289gIiSx+HZCrnQ0jTQ+apU/RNnvElPsa7zYrvwCF1K9nxGxFEnql4njOzpWeefZSrFJR
 MfFt6iDUH8lYx/EHb5fAea+2hI2LSgzeZm1rd4EM64HLXsUoAzyp4aHO+MifzywHVxM06NXMNnB
 3IGZMpnq3vB4f688KptTY3AcNdZj4wMaxgV1mrk6sGT3tOx4Tbq/RwFO0vAkvyDzpeyMy5Tjd+N
 sp3REV8gTCVmhycLlbQ==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b103f8f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=cvCJp67efXDXCVtn5lUA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: PVrgH7pQn57qFwntRd5Ds7_ThyqzJuHz
X-Proofpoint-ORIG-GUID: PVrgH7pQn57qFwntRd5Ds7_ThyqzJuHz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX8ppo4K6LcQY3
 FhkA1UE+oxc4PAssaG8DtOzBoyzJGPTCFPyhCm1xxxsroDO0rnm0uzu4u6u1a/UeV6fqXM8PvK/
 WH6BLOHMEr9DHndOVbm7xwR68XfsVvQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

Qualcomm Maili MTP is susceptible to a synchronous external abort
(ESR=0x96000010) during early boot while fdt_scan_reserved_mem() is
zeroing its reserved memory metadata. This fault is caused by the kernel
inadvertently accessing hypervisor-owned memory that is not properly
marked as reserved.

Add the missing no-map reserved-memory regions.

Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 0aa5bd4ea21c3aad928fb89d5d7c454e4e120f93..67fec15f6549c3d6ab40d0f5827205cc74d12d73 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -317,6 +317,16 @@ reserved-memory {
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

