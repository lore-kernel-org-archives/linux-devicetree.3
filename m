Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199327;
	b=YHUijQyAFsYuZgl4kv24JXippsw38kYKb1+mQvYc1opD/eZtLIBJ+nyVNzYKpzLymXJR
	 MMH7e0Y0bG9aFbIdNjfAn5ZWbZEtkA8gWgxRSq1biOOEf11gRXGKgLWLvCfvW/HzDViZP
	 bvbmgCR+InU97wkeOUHnY30CCo3WsqmY2fBL4U5+x1ajeZbNqAgAFqcQMQqD0IsqH3E+/
	 b7lqBR2FIq3XmPAAVr48gk8INNgNLwHJ7Hy2UQZaRrucjtIkJac4n1Ykkoz+waRXrvYv6
	 Pizbo5pqpcVTwXZgswA6hb62Inx1p0o8n6IDc7PFGc48Yc1HJjFpOpcUmtr9nN+vWXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
	b=rPB2246y/5USCfAjCqNyYy0aDHM12tQDJHorMMYG6uORFnbNspmIImIxZLr3aK6/ZNkD
	 +NdiuNwhzvcDtJYpAJQ9I/5ojSzd+ozB5iiJc+DAdJnww7jzVaVrLAXHStQc5XQz/sHta
	 1/lPe+mgEzRKdoB4iXDaYCFSJYLqi990Hf16Mf7SKO/hfyGzZbfQJ+5ru8QEV+4CzCl7W
	 rfMtwhtheaMS5210EM+QpoPMkBkxzahKUKMTrEMyicDipH2/hoNlkbG+fjT5/SUZP6S2a
	 B69oxTF4vI61ZY5SVT9aCSc+bLp6s49lqv/7PThTnShpMh0U1W+uB56IerXgd8N6SGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcFkiVbZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpOwxrmn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B962F606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B962F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcFkiVbZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpOwxrmn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLGH3193174
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 08:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=; b=hcFkiVbZfVnowVh/
	YyWqW3Kskwi7H/Sbqea6bev4lWNIeDNmNcz6YivPcQmsrJEiDIcrRK/pEnyQX9Un
	IRSSrf1rqjOd6aWZMyltL4+JU301Yfz6bbycFGCUys2nk/KvUHQNE9ufokNHVfA4
	Z9tNp/kI1L9zjnAEzF0W6d6ggFxz79MzgZK4POVUv/w0H5elVKAW91/ak525EKjX
	eTTXfDwvpf0untYVoMuU4v44Sf6GDR6ZJB6kd7Vq1evDXs1wstSU/NInJGiKmOw5
	EA7sXC6VQSvO1nIQR2DlsvNVXYxs5BkiUqVGgSnw+SDd8pJWnPDfBJ7vB9zrcfRP
	Ponkyg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92hmc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:15:25 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso15691976eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199325; x=1796804125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=WpOwxrmntfM5Qy6USsHYxbm3fPdfJDS+K1Eh7PZnKdaskcMD0IFgeUQOpWj27c5yaF
         AdOG4lc3Y70cGUkvGxrK7duFI7JNQO1yNPqmOoGkjc6BWhx1WTTpb9cJxSmyf/uL2C/+
         HmZHXYj08b3/IMYKmb2BffMcK6X2Uir5d5A7oZTd63yR4JgLTdBNwzCjGgOmgfJi0jpE
         mRyQRSRpBImNoFH7s8pYZPpdZtnwpYNqwrimE4x6olB9AQKjruXeTJz30RdS0uCDsx3N
         7XPMYkTvDxop88EEXIWBREu+7gQvNMtEBBvtNeTC4rEii+yd9tZQmTcdZDylMR/XbAQZ
         H/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199325; x=1796804125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=adHcuHqOfEPQqU0RiaMC3dwmciL+cIEq3kM6SlqfukGnPzgKpfXF7/vFb/WdpfKNhs
         yDcaTDnZisNdsH4eoVO3gkAkP/MUTe/ASYQTAXXajY2bLf0TwKrg3w472htkalhJOolL
         Sa+14x+ANE3u8Pu8LSD3XzS2A5rO6NLgsz5qz/UveRzz3LUJq/5m/ndGvhgCDbLomrUn
         AeX+StIAevd/+I/yDNUxcf3hdNsi7oBR5cvdoK66SJpw7nTlOZdqMh1wDCT5wzoUbtBB
         M+rmFn4ENRyar8JR8ooZUrqu+nHV7fxpEnZoZq2H3XvzwLinJkWkW4etJmJGgNG/FLzQ
         73mQ==
X-Forwarded-Encrypted: i=1; AL+hErFd39EzwVgpZE/wpMW01RKiH1U01iVWIcZPLuF8oEFQSxDUaZtWExPgZPExamRrgsIuWsBGH42Tyz8+@vger.kernel.org
X-Gm-Message-State: APuU4Z/0G9oAZDineMBkZjV0cJ7ZIl6IhXlGgkVfojcsWGO+0/3WqUev
	kjIgS9wICw842U4MwPsQbK5Fj7cfTWFQrD9I78ZQvi82FpHYgsiTs6fe+kN4nl0BVy6yMY/bD1Z
	xhME4EBFk4zrJe3TvSiKMDDxsN9tzcMzFi+QFpIcwnleqXPAGQKkptMo+2dWERUrZ
X-Gm-Gg: AZFdTZfKlO1bH/8/vEwM58+cRVhEZCO8PtH7LsaQk+5xDI1KVVtOwTlUFZWeFnvOiC8
	/jM3CvGxBNVVgLBG7L2uugiCL9ZZISQTb1TKjGpzugA1+YW/mLeW+Xc0us0wlrrR4/gUeVmzKil
	HQJgJ9/NiHP5xipL/BuEkyMn0p7OYFYZU2lGISQkgNGTw+DjBzP6Ru6tR6HeRZBHzSX2W7xFR+u
	8OviEfWLoNovW+4TwBWFgcaDTrzxdi5FLyp68qhD98koY4ufh2+ThVh7RTJck0DyeXRBULCT7ja
	TIdwxalun8rhNJKndD9VtWrVtGIUM2cKC+wx/xLp9slWUgUNxdxPM4voDZHKpainlK9TM1exWnb
	ucLfhhCzmLVGGWEVzI9XTcHFe2KLOzre1e6fOW37kWieWqqSrtiuHoYfieH94PhzpOTnlttW2K3
	rxINPMOSqVxg==
X-Received: by 2002:a05:701b:454e:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1b5569bffbbmr33449056c88.25.1796199325269;
        Wed, 02 Dec 2026 00:15:25 -0800 (PST)
X-Received: by 2002:a05:701b:454e:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1b5569bffbbmr33449026c88.25.1796199324663;
        Wed, 02 Dec 2026 00:15:24 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:24 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:45:00 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom: talos: Add opp-level for UFS gear
 speed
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
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-3-e2fe4cbce19d@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXxAqKp6+kNEFF
 0wtBf97xlVOgv6nlGBnrZ1ZEi8iAGtWpIW4emw1DlNTGKz4qXZfJbdqRn5dx5lzKqZWRKjoDcaj
 ae2jPbKUu59lXK6rCpHZx/T617d1gZSgkAdJN4V2vHK4tIIbwZuOBrbq37nDx/ANLRKoYWqhJm/
 28BiKJsjEaP8zMthsIp44p5XrF2Beawh7bn6V62Qn6EzuLW3QMTtsB8UZ2b7hYxJnm0N29enwlr
 onCC7NR9k4Ai4Xe6+rqMrPgr88LRSt5cXx6ru+SPikbuaZIaVcTMfUhbn4W2m+mgPWZwq4D6Ndv
 8PGlN5m1vXxmiGPzqhQAz4OlyhNcqbrAhkJF50W32uU6cbzfsjG0E82SaxhTnFq9MEdQvFJzuiX
 5RuIT6teKPXkcGlBbcSsGwzPKPk8rDAf/WKBpKs5ckD2G/y1cTpbqLiNUW8BuOq7gBAr1SFrkEk
 Pqv7QlWC2uomux0b9bA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fd39d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXxzGCHiBNWKtN
 GnNKWMF4JNd46Jml6rRwcDPZ6pdGDxCfpyhqaQHnxCa4GIsIOJLE0ZFgA30OL6QpSD6Na9O1SYK
 ouW37KMcNV2IqulDFOqWRtfb3wERVuQ=
X-Proofpoint-ORIG-GUID: PrDgZ3ydFQS-0J3oQMtFsPKSVvfEAcCt
X-Proofpoint-GUID: PrDgZ3ydFQS-0J3oQMtFsPKSVvfEAcCt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020032

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 50MHz, G1 at 100MHz, G3 at 200MHz).

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..b9e21108637d 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1498,6 +1498,7 @@ opp-50000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <75000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -1510,6 +1511,7 @@ opp-100000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <150000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -1522,6 +1524,7 @@ opp-200000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <300000000>;
+					opp-level = <3>;
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

