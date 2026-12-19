Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655146;
	b=Z5lrj+WBss6RPSy7eJeNhRl3XKpUUdtQP0NjzaSCfBM9PRUwQnjIpDOuo/8tB8FytmTS
	 z6p0Ic6A2FU4H53vlGhRPZ+QUYgfQq2sK5N0RWhvO2UtagiAJkmhD+tsyJdhueE2FVjD/
	 ExgASwCX8VBK9fMYwoVGTV0L1UuQ8/tESSabg7DtAaqWXzmrcnMKfJ8sdwPXw2mU/XXz0
	 WoEODJlnQi12kuBdW4UrTIENFyytORgoFF7tJ8HIRegdnUeHt9teyqdFM+A0eb5NKJfOp
	 WDRm83wdMVOqrxUYPpkayB/7GN21LaLu2EvbEF0Oy4EzRiuoJKXYRPT+UFCu2F1u4pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y/cJY3r9L714e77MJvrjAcqGi0PGrhtMfK0pwKaS2H8=;
	b=Eo/bY6B1KVCYH4QXyPE1AKvmWa5hk9tZ+4Gmtb3nhvvo8ksPT9g/8u2EnqJ3bSWS5xCH
	 XmvwMBzxAwCoN9N/DA2Z01dl3N74cuo3AfX8BVE18vAJVHs8JJOTqUqM5ABNiZBPgRes0
	 ip5Kf0NHBslNWGhTeOaqnVYS1bZr8llzw6jf9ScKcdyutETb01PhpHlVXni+ru5UBhcT2
	 vwXXXmE4dpwnGtxG+XQla3W0LHKzebvQk9eo2sx2Lc0QfobubpHa+4GE0gSSoF4hA9981
	 ZZeMIp1yZTpQkeMj0dowo0j8kPNFUOEXtH5lFczR4flbsKRbecBX3pnPfoO8UXJd5NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jlsc7b2Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aqV31G/z";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972B1606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972B1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jlsc7b2Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqV31G/z
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2lpLV291935
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y/cJY3r9L714e77MJvrjAcqGi0PGrhtMfK0pwKaS2H8=; b=jlsc7b2Q1jrt2arG
	CcxA/N/cmfsSO9mmueU7NAMLdHav19gEqLXlOGCKM25qNv/zcwSjJZDGNmu37Q5E
	z2ck5oiym4VV6Nj5c6E2mbAwvK14P6BM3kZtfBAhMIsZkqsJor79mhoLFOmZsLnh
	m3rZAzU3A/xqAT4Qu+zG8F5B/asowYNsKF37n+41BB81ClrRHZTG/frWWN5H1pXs
	oJ3qFHbxrMILpGPolm6mbRGtAGMEwLlReUIatJIgKJrrUgfSz6j1OaBYTDUTAqze
	s5+0GiLg94UdZnS/goZESVRE7mnioklVtqXB7bSMOkE5+ySaquaje58RWzcAjDIA
	kguVJQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g9mp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:04 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a4824d836so6682417eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655144; x=1798259944; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/cJY3r9L714e77MJvrjAcqGi0PGrhtMfK0pwKaS2H8=;
        b=aqV31G/zqDjszfs8FwqLXscGw6yN5c1ZMvrpdY6W1FKOmuimNzCRpdW9Owe58bnyDk
         su0Ep6IUdIofW0vf/2PJfQP9rbY+lA+SLpK7BNYRGBQn1obCXTKiurx8C9W8mCDEMBmj
         imYYl41brGj7h5PT7VBK+F7CWt8+NpTdvEfPOUa1cEYOg3KUPSXq9cw0416KJQgeQqvr
         nnBpBNTav1pQqiEKXzSDP5v7apQpTiGa2bTSt0tX/UytRHVisGUQ2DHY95LmGC7ZyaK5
         OuZSO7Ou8E6XCGXFzxAOXBGogyi5gbTAAzj/Wfwf4G/ceIJelxBIiaawXzHgn42QWpiA
         JBoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655144; x=1798259944;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/cJY3r9L714e77MJvrjAcqGi0PGrhtMfK0pwKaS2H8=;
        b=lAFHqGkMol0G5A9fgNzMGLhx9mbe8lNPQpP4Y8SQAlOq0fiW0jKTdNIgytl0SmYTIm
         sy0AAtXK3Hnl98/4TwpbnK/TSyAjHOiVKxw8McrvaeXbDnbLqbevXqgshMunM20r17RI
         ooeumSntWoshoqONdqXC5Kg4wYWV7U2vfWZzBhAKTV5l40TbnXJS28XL0WJf4cgIPuSY
         h+9B4SDcRUZuHrAE1egM+hn15LUG1zOgPjkLKcNVYscHLaUjUK7ngFAnIk+Rw4uIpiPk
         mGQur54ZUQCoJZeYX8BpjE0M0ZkAVvPa3tV2bcVb2fn+6gCL7cxM0OvEiAU3V5fjlUQF
         XDtw==
X-Forwarded-Encrypted: i=1; AL+hErHY0TcCTBn54Dhb+dOFT+HPdmcjmS+dr7KFUT7eUmwNIjy4kx0wzc4xsljSriHZMhcVIvqwWOJIHj4v@vger.kernel.org
X-Gm-Message-State: AB4q+uF+YSXaawuNhbCbaV1B6FovKYqJaWpeXS8J0/SAxM5gUvIP2bTR
	v37T1oEjfLTlf0PfzjFGTwD+Ps5nb/RNHiKg45mLzHt0UsbhpEHnPVwVp5tQ3ZQiglc5cvcoIXI
	0YXCHNTewTRmbPQhIgLxHCeY6cJAbjtsH2v25yRZorxPzr6+gnkpOA13Gnqg7ORpT
X-Gm-Gg: AZFdTZfpB6eQs5alA/I+78CCsc9xGSu0+NGgFTLjNesIwqosOYS2itxuqR4yC+zsqIa
	CCQDDiLv0fUaXysjNRLhLvkeGD1fdgXclvEdnvwKYG+F/rtAHDN+PwqHeKuZ606QTySjfE0KvcC
	JBeJiKqQ1ufC6eEGd01gFz5vXUzub7MfAV187UbUzksZIcfdIGch5XKa0AajZMSLPp3HPnQ2Yp/
	j4qzgNZf9qumPv4Trc2LkejZO9f9UVI27Z8P9YWSKRaqZo1AxF1iXk5dfy1xCb7/iT+c4W4eKce
	h1p9FBEBqCoeo98B8WoCGXdrpdObGEns2FM6bw9JKcoaaWR9Uz+qP1D0WNtClyxMWN3SNmjLkFH
	gb0PAW34duGPmdy/2VGNySK2E7c6LPUd1pYDFqU4/K6Zlv8PtOi/6z4nnU5Opu1tre9JQkZdtDB
	XqGFyDGofPUu7RogEcK9p5S+WYvmAX66V1OfmrbSRDx5vdoZxSxmjEOWbDh9VaO1DvdkTsoaakL
	JOEVnQOT0w6KtCP
X-Received: by 2002:a05:693c:2341:20b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38a9f3c510emr198554eec.16.1797655143554;
        Fri, 18 Dec 2026 20:39:03 -0800 (PST)
X-Received: by 2002:a05:693c:2341:20b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38a9f3c510emr198511eec.16.1797655142874;
        Fri, 18 Dec 2026 20:39:02 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:02 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:18 +0530
Subject: [PATCH v10 08/12] arm64: dts: qcom: ipq5210: Enable download mode
 support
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
Message-Id: <20261219-08-dts-v10-8-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX76hYiKOXaHrB
 kMmSZdhozOWdORcPzAlMpNmK3IdX8bZMOudicHg+FSbsgPrR3dnpyucRSwauom0sNr57CTcr9vU
 1LGvQBRUY7WKfl1WEqD9eAjAvOpaUiOGB3Z7fJWxzkeBrwlu19TA25XRg4h13R9hVKEGd2hoDYW
 XEjRrvnkrqxjMmyGPzPAGaLE6h0Fr9skL+sXHQ1sDCXyojy2xGTrFg9pu6pZATsuT1hQ/fZzI1+
 36p8RIIEcBsk/8fXygdLPhMKZ2iV7z/kRDJG8XvIN2h27HkVqLkbl9OwxHKyq6+geJ/O2DreBA/
 zlOE74PRgOgnMfs9P8IqSzDACq8Zcz18WGXlYP+YGAOvCTt4BLIRXpnLD411C8NmOPascdP3W9D
 KbMeXjvpPoE21zoLbOGT177qsv+KZehkMclmZVTqF26hUjX46bhYSuaWj2t0z0UrIiYafhgRWGG
 oPgHDfENVXm0WQrblvQ==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b260a68 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Z1SsOzVGKYioKmY9djYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: wXBlgjs-euR-KjaNuMwoS9K3KziTKkZ6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX2HBLmmS1M7YP
 tG50NBna5nqsNVUSv4MxwlN81Holl2azzZacp+9D1xUG/E4NHwkZGR5Ve7eeZcZyv5Yg7HS2tjr
 WvU2+N8TDs4DUkx2gUipo+X+D2vwlE8=
X-Proofpoint-ORIG-GUID: wXBlgjs-euR-KjaNuMwoS9K3KziTKkZ6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Enable the support for download mode to collect the crashdumps if
system crashes, to debug crashes extensively.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 1110362baedc..2be33ffc93d9 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -121,6 +121,7 @@ optee {
 
 		scm {
 			compatible = "qcom,scm-ipq5210", "qcom,scm";
+			qcom,dload-mode = <&tcsr 0x25100>;
 		};
 	};
 
@@ -417,6 +418,11 @@ tcsr_mutex: hwlock@1905000 {
 			#hwlock-cells = <1>;
 		};
 
+		tcsr: syscon@1937000 {
+			compatible = "qcom,tcsr-ipq5210", "syscon";
+			reg = <0x0 0x01937000 0x0 0x2b000>;
+		};
+
 		qupv3: geniqup@1ac0000 {
 			compatible = "qcom,geni-se-qup";
 			reg = <0x0 0x01ac0000 0x0 0x2000>;

-- 
2.34.1

