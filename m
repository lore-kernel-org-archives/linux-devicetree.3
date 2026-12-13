Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148525;
	b=JcpxakS2UTnJiUEEE6XTmR2kxN2c39cB5iz9V8CVuzfnkMQgW8wx8GDHy/EnfXFUNdLf
	 v/otkhSttpa2uBrJbj/QvQQB8HYdU+W0UavEEwdJjGvK7fmE0+JCrD4U+P6L00hYGwPEP
	 uSflmU5tZ1YdNlWAPA7yIOCxhyp7RcLOoFoTaOSWyBVBSvpzDBRxkE7Pn6L9crXHHkPs1
	 tzNBfKGeTYzx/qAgFRkPTzYSpZOgZObgd3uBqmC770iXhNPrkCbtmNwdkONGUVhCvYBFv
	 L8iRgtwUMn5VmAufij0bt9z76bgqtfjwciTNh5dtHOiqtXuNS/Ow27WI5Bx+rgwZegA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IQxqJT2kCw5lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=;
	b=12Qg27//3W1nqwOcwg/ATok/VZojqYbYRHFZXo/td3AeTO399YLKLARtUingfMQS4ixP
	 +oO6mttP4PDNXQrrvdGVuPL9ea03EvHZcNDxQY1FkiAr8TdUWyIlvxN26TlbIauWsc+DT
	 fhD1NBMfDCj4ToAMhhcnTvnyL8fEwmNigZp6QoKWtJnaM/lgwq3aLXUa1wQBwS2lpcFJl
	 9w4wahux2zgzEtz+dqc1sHHFCLa5Ew7SWAyxaIVBUJGRBxPWThfKeiiypV+2HOUNWyuNa
	 dXdPtaLm/F6YRUxXm5vE4dKW38hfDYJO5vqxH6qeYbSuwUppbXd/BVSM6qpbsfLRn8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QxKGyzg9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YwOWCSig;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA3F606A695
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA3F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QxKGyzg9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YwOWCSig
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaQm4069163
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IQxqJT2kCw5
	lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=; b=QxKGyzg9tUGzO6F8ef+swg0LKSx
	RDBquvnvlBuBAeodFfPov0RVr7i4J8s2cHWQz662jtvI5SllfejDx9C/bKSYPpxh
	6bkB2bOvgn1mDbqi2MKVrRkDCU+5KhQmaYoilvzKx5F6Co9n87XS9l8jjFaCLquj
	wbiox6IkMOAetIwpst+2IcDNS3lKvyilX+y5LJ5uL1Wa4PJRywxe9z1Ct2/242Ey
	EBCsBYV8LLKBsE9p6jC8BXPg3m4nvAUrGjPL9uirivrNl0l353ivzueT4q4xbHds
	srssNnOY3EwAuhfkFjhvcIduw+VtWOYuHb2RADWvq4GMnLE6IBdlwwnxDiw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkt88c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:24 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso4131422eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148523; x=1797753323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQxqJT2kCw5lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=;
        b=YwOWCSigaZQchNa2IFCxuX6sxjjSudrd933r0/+ov0C586vYIquQCNTKYy7UbJx/qh
         jfZFnwjcvX6lCpfwhaM6RvOamXHNHiMTkCu5m75LpVtD0vF9lxPGHiL7aBDf6wFwcpOo
         zjkrMC6V10rnTQ/0c+SPCd7YD+r9pmXLP4tPQxoblTJHN+GYFG2LhLfoRjiXdYmjHH06
         DXcmNZnrE6FoaPnbhAXSy1DfseMZDTS96HoD+v4fOEi58LXBOpdd2TpOqrA06SBf0QMe
         qJjH374q8C0hX4IQ65A53F4NqKNCxL6pYe72KHuJWYj/BQpCZCcNv92xl0fg8iTaXvwM
         2vLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148523; x=1797753323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQxqJT2kCw5lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=;
        b=tOwuJ8iwB5qY94MGTtLNS1KSqD33xXbH1dMJrc7FZFHz+bb1qSlgiY5Atd61/ur+IP
         Gs+jQOHgW032eWuwu5hUTyth5v5A6moOpY1Fh8D3s97BXgeRbl3F00Qr6tW1jpJY1hG+
         J5fzRft8L8XK1XGhTczHhFQ+hnOXeaQZsIaN2LCYqZ3Z2epKk9q3bF7+4TwXuaBBWYrk
         jvKZrWp7RT/+sQTe2OSLIyB86y43osFmvuihURFvYwlpadtmafGR3RoAuP6wB0DD5k25
         v1x/3pQjGZebJ4xc48fWNpYuJGt6XTx8FpqAfoOjJvHDXQ1qcG24iyjVnEgiXf68nsUr
         53Kg==
X-Forwarded-Encrypted: i=1; AL+hErFVo3yvmP2AGyS3Amp4lYCOEdTH4YuuQ1Qmt28Bk9yPt5ozHEjDfeprcTHtblNmUwSfloxyZ602dfvq@vger.kernel.org
X-Gm-Message-State: AB4q+uFOWuNS03LLpFK3byB81/2kOnnYItlWP9KOrbH6zrSaIBDS7HDm
	tyXldbUzeg8L/1RoHFZiZoI/zSUTdA0ikbfyCkA+x+L3cQrv94kjPSGWESBg/uYNwM7bDZUGwnO
	PGUL2C6bHoeKLsC8vhb3U6MfUB5fcv9lZT3jzMr0Ls/vmJmEeMNN69mQYBrbGjU/I
X-Gm-Gg: AZFdTZcltL4PoiGWqsZQmpsgC0+WNTmtzYHcT4/xvAg6UAFcGlZWCbfIBS4SM3Tpao4
	mWa42zBtF/i9sTEckLhyW7AHeK+Z9zuS5ZFOEw0PCNkKAdKMNF69oJjW7r0Xsm9waJJWsn8ahJf
	JjwdosDxJCvhkFXYenQEIbnpKII115ht/4EB2hYGTCLkDBWp50CUn3Xz5oickK4C+zlR+bCdloX
	bOdBq/eGf0Kpd3xo9aw5lRyFytGY3i5KOyGGN89vOWoL8V4krFV+xvhWfjqoFxJlGkRTViHMq0J
	cq0w+rQZuFYkId7Jr6Nlojfd48rzH7xNK1z0jtEH94g9k2amZiJcBcWul/zaf6dRNEJqum2xXCb
	JLddMkQgpyv1h51ChdftF0X1Q3i3oXr6zMCR0h2ChKl9ZzkcHMliDTT2KBQKvTyL43geHZEBmEa
	FtrgLfZC3iRqHQjcacu4kAxGmddA9Ooe9fQqoYSpA67/Y=
X-Received: by 2002:a05:7300:8188:b0:389:f269:35dd with SMTP id 5a478bee46e88-389f63ee605mr5374308eec.36.1797148523207;
        Sat, 12 Dec 2026 23:55:23 -0800 (PST)
X-Received: by 2002:a05:7300:8188:b0:389:f269:35dd with SMTP id 5a478bee46e88-389f63ee605mr5374277eec.36.1797148522749;
        Sat, 12 Dec 2026 23:55:22 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:22 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 05/14] arm64: dts: qcom: kaanapali: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:32 +0800
Message-ID: <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX2ju4UhURLpKj
 n0zf36CXVIPN+53+dDQUUkE3vQwkSPn5gGoSEsgVfA2q8WVvUMZej1YK6OPDIW3UfKdHKai6Dq5
 TdVE9CKZyLgelo5GBGysuT0bwj02lnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX8j3e+MWlQxCT
 8yk3VD2UW4n11QJ3JMyXYu71R23DUp2Yhlw0Fke16oHlKVMD/ZxrHbQ/yATaDmC84kDAsI76Ebg
 09pQW2rKyMA3YYM6MnrmNNUw2W9qYm9z7czDKgfIJY7o1MOp3BYjchi094rGS2WkmLfCot88aqc
 W8Dxt/+k51sbU28Fmpxlu6zCjSjgR1tvzuNUcxXIjkNxiGtPkg9YYpTMGVUtibQVoDhm24QavBs
 MeT4NtiX3yXRi1+vq3srBULN03qoc7uZ6NmTvarz9dQe+Y9oqfG34X1g6k5u5kGxpFNtfqP33EH
 lKJzYBBvYLclzqHgnLeOvT+JTnPfPMMzlKUKJd+FhQfwhxBp7nFDIpld9H6dgRyV1RULcKOKIt+
 R+E+8vxFL/ylfXiNsG1ZbijP3K3jeBzOIyFGDhCQE2oAXM5q47JWqwF5tapA/Eb+AtW6u/nVBDQ
 lRPpYFfFOmWieNxQrHw==
X-Proofpoint-GUID: E5Pmcy_TeGDq6GttryO6k9-J0TB5jZlL
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1e4f6c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: E5Pmcy_TeGDq6GttryO6k9-J0TB5jZlL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: bc7b4b4ab2f0 ("arm64: dts: qcom: kaanapali: Add ADSP and CDSP for Kaanapali SoC")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 9717660c465c..3138ec79865b 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -7340,9 +7340,9 @@ compute-cb@8 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x196c 0x0>,
 							 <&apps_smmu 0x0c2c 0x00>,
 							 <&apps_smmu 0x0c0c 0x40>,
@@ -7350,9 +7350,9 @@ compute-cb@12 {
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x196d 0x0>,
 							 <&apps_smmu 0x0c0d 0x40>,
 							 <&apps_smmu 0x0c2e 0x0>,
-- 
2.43.0

