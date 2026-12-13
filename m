Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148521;
	b=gzyhNK47azFBYfkgpNPjIljh9JYpi8cIyp9XnPNeFvejBTUVv+Ksklna1mTBF/TxEzdV
	 rcA7qbcRQy2ZXBj4OQgZIkV+hEkqKCpETe9YvCsnBIlAyNlh2+gpSFV0cSiTUu7JM4+Lt
	 opDBUM6ilP40BYO3Zy2quHmX5iwj4toYKbptw2K9tnXjY0FGx+gCr9bkb/I4g3QNNn7WI
	 FtsbDevsu3Xs/uuPXs+E1hXyXC9kIMP59Pfcgacp1ATPQiusQ3ESjoIQWArlL/jmpm0/A
	 HY3rtMvaC+H8piiF0WKdTTU7iosUIxn5LZTUxxZ1cQDIFdAanVuRvTWqfzUyIWpK48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5R1Es1ftpwYhQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=;
	b=5Hx+R3s/5tbocLY4wHr3Eu4u9VbaCMflH/HgD2t4glGSjMHSBfm0CUdSfqOMs/3FfdN8
	 G/FKLzuF3n73Fe7FMOWKNQETABBcp3T9yzi6wwNjXRKiYyf5yus2FEFkMpiuRhe8XFZOX
	 hMHO8a/6ToLRg/h27pSoOFZ/mrtET0gO+9FUEgpuLpWrq+XpZkUgzbWXl7I84j2DVdhzc
	 WG2/wJcyBmmsf76NDmE5kWT3FWVP262IZw83q8OVRu+9EcM09lQdWGZ8Xj3JWAXgD/GXE
	 MQ3j4xxqSooplJPQhSgLrrApvQR33cdAPzG9rRvUYOgrS+HwKbdihxQT9SH9ZDY72lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W2VjBjFT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuWNovdi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB689606A338
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB689606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W2VjBjFT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuWNovdi
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaTWh4138289
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5R1Es1ftpwY
	hQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=; b=W2VjBjFToXEQeb0Tnx+ArzwTqLM
	SaskOIIhVOorOg535UNLQStGkvObnD7EJ9YTiLJ4l9mRl+FrYWRw6Gv1HzCkBIG+
	7oyrGlKhVuIBvxxF5UBPoYtSAonTayCRHFqxtr0ktCcVbPGfU/oHyrNESAXBAVBt
	eLYCqfi2BXV+bz7T6308HnLKc+ADPDZF4wo2NqyslFBiXN+u67jtkQjhyngIf+QR
	a14vfhfpYhMbpO6bCMm89Yidf8uRPPWfpmg9v15Mntyjb6aiAZIYmG6xybolwvnD
	Qr0/Y9nO8boYNwDJZ2qL2c1AV7wqN4YiOExv2UBnG+xC4Mu3fgsJZdk1/4Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj327tp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:20 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3187343eec.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148520; x=1797753320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5R1Es1ftpwYhQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=;
        b=AuWNovdiHYPwGJ/aBVUtAG7lFMs+ahUgL6eT3platdNN/s1S3Ljhm9zG9dhmMGmZoL
         TIfrjLhtXJWD0XqY2dVH8Bt7Qsp2fsdaXehY2e6DTVFGiYP4HVxcayJIKkZo4x+/pdse
         zyrdtlt0BznkQ4geqJQ8URg23Zw0WCEfNX7Pg9G6+Y5HQFFLYQdKJPPM8ig9/us/EVlp
         Q4UZw830L0nYpHx7twD3DWAMQqXg3ImfiWKP6LuM2Rlquggttd5fVqiT37JnVUURF1Ff
         z/lhUK+Sr9JnWD8QuNDGts3UdfuGJveMrFA+dLBpYBjafQTaDLSCT1CCwQy10mXH11LD
         GC+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148520; x=1797753320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5R1Es1ftpwYhQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=;
        b=iX+HOywx5Chxy3qOcJkl6PiVjgcCCg03ASbiMP6OWxVCrpBx7T5WSojiEq2PzE9jmS
         cnZ94oOF3WALcdoqd/LoohJxghqx16DXBl9ADc7FXaZy7bCghssYwJeWXHEoXYNe3NRw
         5HxBJDqZc7COfV5fOyxg1Z6SktjmLbKJI43b209/p8CkNylpoIO63b5zVTdLeldSZvb8
         cfT9IJofJBgz31HUW583DgTUfhNEpxanmm7Sch/lrkUHpwVbqPoSjL4SJhIsGtD8OqRP
         62nxXtj8qaxxEoHxdXtm6lWTjuVgqq3zV5c2rO8wYyN7BJFsR+u9xOAVrbFp+DjMbNPL
         ROkw==
X-Forwarded-Encrypted: i=1; AL+hErHmEpieMbTKYARg9gGD3wBKjqtLqt1rhipVtGoUeeOXyYVvRcnpOo1jb+nNb/58i1ONphSIXYuYUniQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHqwKpbuP1UL61U/CgsA60nfXBbk3kyQ03XLGFFFASopT5xJJ20
	+BqO60DrsMvF89du7ImVxXE1w4RFcjqjQOlQyDcDtBcEjLZx1gpDAu4kQ53DBRKyea+lxe46vs1
	i2T7adFgjU9CNHT9IoyUUjkk1J3HLP5YeahRfx1P/G4P+sKgUqsFANsevi3e5TsC5
X-Gm-Gg: AZFdTZfznSi0NtLrGb42TOcE+v3U4zbkkbyyGgrBBPqpH/E+8gGDer2OlLyAZG8GPJf
	tSLiTMs20iS8qFlHMzW/9qP4RvPUEQIi1S9MBsvlmZ8aX/gSfXPqrBQDIPnzEkD4T4Ms4wdjIWo
	8Z7JvwAmHYhA62b/rKt6NhOchpMpQ2QfJoT3DAUN/zmCi9sVL9yJAOqjt68/MAWhDqUludJ7GSl
	bov/sM5LhxCwEGzi0tC+T5ZZOCFzEAf5yUKxz2CBjBc9HBo99RHp0SP1tWd6clN5RUibTXocbly
	B88kEm3gwTGsNqTsnmkgHX7U8ofvAVnFcpb7c9y8hI/ro+AnY5jFTnD161WZCZ325JCZF6SByBa
	6545F0aVVShBjSfwfBP4toC7V/4VzC/e81KoVMrHQ+xCQoHodUXYdHlMiAs2TxdBNplK/kqg1pn
	5Y2hrI/rrvd0j9iA25BahbpQ1nAqIStTRo8J4vXjav8+M=
X-Received: by 2002:a05:7300:cc12:b0:386:b745:ac60 with SMTP id 5a478bee46e88-389f63e01afmr4317962eec.18.1797148519776;
        Sat, 12 Dec 2026 23:55:19 -0800 (PST)
X-Received: by 2002:a05:7300:cc12:b0:386:b745:ac60 with SMTP id 5a478bee46e88-389f63e01afmr4317939eec.18.1797148519317;
        Sat, 12 Dec 2026 23:55:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:19 -0800 (PST)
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
Subject: [PATCH 04/14] arm64: dts: qcom: hawi: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:31 +0800
Message-ID: <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: SAUNgHMmR6ErgZOGPvZQX7KG9pF-IeW6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX7Do3etTIAbXJ
 2k3N2R1E9h4NrJTydjD8hpwJ262VFhcIP7fX5lTBBkzqWoFrK8crPul37b0r1dWIKApXjCljjlV
 SRCwxkfgprmLNUTUtJ1u6uLfgL20OcKZliApY0gcRqgHTQBHawdfRhW+4jrkmVDYsk/rv+1cLBn
 MvpjAeFcuAX5k1p3OuaW4EKQdk6QNDZ/7iP+jKOyinmGJn9q/167qs/scwWWI8dr5GwRNd0Y2HI
 xk7nX/haIVE3ahFdG0Vh2Yi2ZH/9khq/x+MLcdsFqSBAhhoYhFcU8UyXor510F+IHBVVqHVIy0z
 BAMbq6Rez9ov1zzbtr3+0zLCPbmIj8CkfD938gWa2QCLN6hFnVOOuFHE45+yvNPsMMnR+iu8Nvc
 HODSbdDDP7h3plgtvGb745+LplLh7yqWcbf4+da2Mro96lVCQEzENjKtSp5H4hcAkSWBQgCO1e4
 ARpZsWpBQddzlJWGKMg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e4f68 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=WOXUIq9ts81PG46Sq6UA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXwsuM4CjKtBBv
 O/Jp2OD9Ill43l6FBs8rwKRNaZI1fOi2DT4j9E+AUiJzuWHwyPJFWiSOqTh+pyYaHLJV68q/cYX
 Y+i6ipcj72FHGuCeHpHuCNc3HO19V/I=
X-Proofpoint-ORIG-GUID: SAUNgHMmR6ErgZOGPvZQX7KG9pF-IeW6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..f0762ed70917 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -5552,9 +5552,9 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x080c 0x40>,
 							 <&apps_smmu 0x15cc 0x0>;
-- 
2.43.0

