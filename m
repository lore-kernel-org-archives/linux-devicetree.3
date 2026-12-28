Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451973;
	b=q38Pe8yulx2Jhn7SKOO1MVfCpblFYDyASVoQVafHYaSRG9iJSG/ReXzPI4HRUz9yldpw
	 VMOiYFiEu8KUkZpKnlMsjBskb+X+z/maGSd1mRmo0s1pARwOXYB4SmczZ3ntRQmP62Ljv
	 lV3Spst/brreOGHeUw9Sb9+/n5/jl+SFAFYoUeu10ea1BHSEH902D2dGTBfZEzcOFqDUg
	 QNHY9YkwWFYw8Yz/aDCPmE54UnzH3hkl2FtHy6wr33wuC6wbNTp1bldCWk3iTH8e1hiJf
	 Je/ibcWbywdRrmyQMNr1deA0Ulb6XZpQXAS4v43jm85X7H+KX7rqUIBQUIFvqZBfwTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=;
	b=J0dAqA7T4HmsOedMdnDSzsBOniAC+g1XUp21HvkTWGhVQRBNUmSK7mS0kKGeXzIwvmzM
	 Xt4EDLrLyKB609np11igf77xV6qPIY6NvpJHR7pl5rq6WDJpgzy0OS/rAqxYABVj5je2p
	 QHF/xmJofEdV/ScmR2ouaF3u69NHPtx0woHcGbkfq9mV2Mjp2nSpQ9Cpz0zssFZsMWwod
	 /nT98G+5mYgBu6ao6xwqx1z+NmQmnLHL3IJSbTvDMxiOY0a3tF/aSIiPheY04P6rVzCJz
	 d+1A+GAoXkKA9olkBkE32J/e9xpGtNbr8+K0Ity/jsI0X1DeIARTqRlf/IYIfzLjkUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG6cNhOv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmK38gtU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A55F606A683
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A55F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG6cNhOv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmK38gtU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pFCa1538414
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:59:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=; b=aG6cNhOvvP20dfH8
	ibjCOzKg3flElpwO6Vq8H/qrP/kF3dft/JXKFEJ16h2wFnP4LHdWFI1AHVMmzGL6
	H0fUUgGwGLFwM1/t7X4MAN4NjxrhnQo6IyWIhgEYkBtzbNlABUpmWGSFDRuf9sif
	HHOWgyKwogxv5P50EEDPK5tLxkJpkAb+kRRifZ/hjwb+Wr0hH15n+3na6/cZ6B4m
	VezG/fHh4QftYRf6YRwMm0yC8iu8BpsyPPz3VOBEzJv1ATUWeAhrWAwI5YijxXY9
	068Z5XrzzHGRB3mJAnVwFwxsXqifcso3uza5EqTBRcV96+1WYuZWhPKOsr+ybPJk
	co0eig==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vp3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:59:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb8eb1aac5so3340581a91.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451971; x=1799056771; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=;
        b=fmK38gtU/9f8NXfQsj5lLQbbe7v2D+Ieyr0+XDEJgzKEqt+bSTZ+silq8Mp3rqI4Eg
         5Ik+KORV0GAZKVZKB3faMfRCvQ/dGyD8Tv5zDpaMEDH2uwaHgmAOQt1Q1Dcg9mKBt5VY
         zVlXOmywyH7Nc5IRNv7fT+nNpbq/JQ53zK6x382BKQH47RngxLSRnfTJZTIDoExDESi/
         1Fc5ePSkIZ1ehRa75CAHRL0L29jCeGqr94Dzld4V59xT01XB9TU+KQekw2Jp7iJRCE2g
         aIt5MCh5e2UYzzHReZi3NoodKLZZUDaC/44C+VfKAhiNU+F4JNKy70sA2Jbtq23O/m6g
         jMfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451971; x=1799056771;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=;
        b=Vksr0OBRtwSrllDgfvzwtpRPwJWSzgpkCgWsZjInBUjmM/5jNkNZpqJBIEdFmu8kGE
         AvAGYg6YFTkEovHExAE+rmisHwlw4s1YCSOWPJm/IqZ4EansbkAXb+Yjc5+/LJOmqIs8
         OlQ+UvaAzrOO5YOKKl0Js+susmTJWqYs5JFaBE3PqeT4w6VcgSdqzQ3Ssl6+pF3ohPaF
         sqTH/xoYdYnFNMMLW5bShdu0L/tvm3BQekidt/P/ReGuj+X74LZrLZ6K3dJHiJhXACAd
         Z9/zeZ9C77G/4Vn+CDGLS9/8ScgfmjKM0kyLOCrQENPXQDnnORajiy0xSYf2bBnqpV3d
         wQLw==
X-Forwarded-Encrypted: i=1; AL+hErEJfThCipFUzI+ECsayKV3YdqbJ2GiBd2Xn5sxf+I9merlwQItppXbMz3IxsiivibsN1YnjxuMUrJcX@vger.kernel.org
X-Gm-Message-State: AB4q+uGqjmVZLRQ8Sl39PheV23K/n8xFcUSiv5lFW2q7lkuEBSIgXLa3
	+hPG/LGha8M9krQNEgxQJxuGjRIB8E08f56edJ1BmqCeN5AIjS9+jtr7kE5H3VCVEbiG0pT8EO7
	XmsfymEUKgQLmsKF0xqbvL0JBrBlscduAwXvRUcqBe/64b6rbScTc570zYSkkVBY=
X-Gm-Gg: AZFdTZePmy1t4ymh1aKgsnZbijRmeMcYpjoT+ocA9/takLTkr5CojhWtovz2z7y1wMX
	h0Lf1PgB6sfoCCyajw599ROzdI6ziMTApwfQOkcuXxApZCETkWVFa7LRUOudn2hZCvQ/hLhN9Oe
	Q4LWduIMzjURDYBw6YPp/cm8QvtixEmsb0ZIjgqiUO3/xpM5JpT9019Y3UrQ5RTa8fgr9WdER39
	gXZQqYajnsNEH69BweLHO5KS/t5PEuHjusNZJfeahYBDDgEXRD8/uLPwe27mhiqMQeWX3AXgIl6
	WfOh09jEdX5oagwarDg6gmxZznNITDFUWwGYrmGNX8UMe5Yv6ncU6IoRrJefFtJT3ly/F4TjdIq
	RUq1NTe/d1HhBBoJiT524XPhfNfpOkwk9SNLVjv3t9acsw73qP6GLoIdT1vNNM0qu3RKZ8CkZTC
	ivFRv/SJcKC5yQOA==
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr15067576a91.13.1798451971189;
        Mon, 28 Dec 2026 01:59:31 -0800 (PST)
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr15067556a91.13.1798451970674;
        Mon, 28 Dec 2026 01:59:30 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23002004a91.4.2026.12.28.01.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:30 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:29:03 +0530
Subject: [PATCH 3/3] arm64: dts: qcom: shikra: mark Type-C port as wakeup
 source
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
Message-Id: <20261228-add_wakeup_support_pmic_typec-v1-3-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451951; l=1228;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=glPyyVttRJf5JS8yMMtw67ikjXpmBJE8ADx2YP0TUlI=;
 b=1Jo/WqMYBnOSAuKFUXEGUlG/VQv0RjnTk9HTeSGmP+rHdtYk1le5kYnECjs+G8f9NR4fy91rb
 4hfLhjaqy0AA+8dsCGlN4/ko4UWw08IpCv8KBORc4mTHoEdlszqZZ7G
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b323303 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=q1YP9pBv3rlzRUsfnmUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: rKt4DBWfuAviHaIFeLFr-sQ60n-oLfbW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX2/BpcbEFAoaI
 Fu07wJNwhgBKcvZxJuwnF9LrKuxuHBunF/IBurFR2HoVFHPj4p8oH4OKxqbKWVlqi0Wxfb64kY0
 ZmU6bruKLgkH/UuGLMamfIete5VNWX2AibddTmutkX9LnGgw5IaB1KyF24wWLisGJWNQizKx6m3
 zv0NsJC78BPTJ1lkG5HRc0eYEb1bcMHn/euXtkZ7sGyE4JJ4ug9uMoZy2DlrZ/GP0q3Yw4es/g7
 4JcNf1fMDVM8bx3FbHz9YnvXwjL4TtVa+3LAqRN1TamQgOEt5MtXQlZouv65+rzLwzyl6qlOXfr
 PuoA+LQOjpQb/yUHQZbZffui+qTb1UhiKT0cBO2DlfO5s2Kdxu2+ikfzZ2OE1eed/JEpuxEOV/d
 Sg+l2UlUfatXVyz1XT4CGTBK+4Kabe+vyDoSkF5Q71nqvkqTJqnFdDJczWTrDg14Ag6nN2MNw2p
 uvMe5nRMC47u6xwjtiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX9KOy34s3Aw0z
 hsDeOevbpbGQM6NBW6qbIax10uypF/jKS5BRX+qTSY4ktcCDv0gY88waNxqTAKnkVXk0KHfKaSQ
 owWyfgLLcFbVZMoo79eKolIdgfH0VVY=
X-Proofpoint-GUID: rKt4DBWfuAviHaIFeLFr-sQ60n-oLfbW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280038

Allow VBUS and cable attach/detach events on the Type-C port to wake
the system from suspend, on Shikra CQM and CQS EVK boards.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts | 4 ++++
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
index bde3b7d81ace..600df7014a74 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
@@ -56,6 +56,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&pm4125_typec {
+	wakeup-source;
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
index 2ded25c4304e..1d6510dae499 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
@@ -52,6 +52,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&pm4125_typec {
+	wakeup-source;
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;

-- 
2.34.1

