Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858626;
	b=mRQnUbxdh4S11QOz2y8YdtEImkm95PfBDhOLgvOGmfG0Zahjihz4ZxtSFaQx4e4hQH40
	 jWzhU1p6NW4R2unQlYm1thv9nZvK69+iWxWTqnhz8vceuFa60YOdLib07aKJBlclqtQqL
	 KYm89p0YOOB+rIdpIq1OkNynZmkZIU13oBYpzSec/k2ytjwlLn59B+Ub57IDhDi0grm+u
	 g202zb+YpM+ewfdRssGmqcLATIzOFIIweySzzVa8bRafyvNcSOjuaK0cLvOCYC7I19nJt
	 C1NM3XDiNIsPqe/3kKN9XAVe7tDfjecRNC7xepmZbBFkHGlSKFtxGfq7wjwXsdo5r8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0gJbYpaHg=;
	b=PK3gl4V/acIBPfnJayyBBY97Insv+th0eZZtlpHjgNNlv9WojmoqBkdKsr3VINl6WRnk
	 g8CmeyOkRmgXj1lBf2ZhqJPvSAibGu9XrxjWanFYz9x46+gUK8X3I432+zUEXxxQnfuk1
	 pqEzUWNiasr+4kUH2sALXFrF3FO8tUvtIK5FFbUzA8j6hnC5o6TxSocg+XlFpAfQB42fb
	 B7Ky6c6ZzEs43rJZTRMsrwpEDj0E2NQKwREHwo505VvwojaKGBMO1RwzlzTYT3rO7y89y
	 h7eobOdz+M0anUTQFnEyPuUKNWJPPzxysIzE4y2f+mQZkkYSFkJFmFYuX48ez7C2Wrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtTKTcS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIRm9tiL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AF5606A33D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27AF5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtTKTcS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIRm9tiL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVA7C095680
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0
	gJbYpaHg=; b=FtTKTcS5TUBIwPWXMTu+acL3jLxnt9Hc1zuNj4fYrdaxHxhq+zh
	zOAd5EI5RWjRF8TiMkAqJKNqLPr67QZg4lQnWSOjQYNwkFRDlbkZuLbDwwBotw91
	3SZiNcPqTGnueZXYBZZHLbSaTr2vI5L9g71XaWEakBjat3vwZA6tWBhAg8EofsG0
	VpwxEJGpLbEMz92tjhThE/By8T59/az7m+jtKg2XEqutcuQqan+UWybLUMxl4ujb
	GOwViNG3cqtA1miYTgWU0abRBtjIt5XEixKnCyjn9t+k1GLrRcLlmSGejWZkycFu
	QFtkgWBKZiZAz3XwPQYnRAbsPrL0ygShDbw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aha84-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:22 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso5697791c88.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858622; x=1798463422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0gJbYpaHg=;
        b=RIRm9tiLcR9sTmYnu9udzVcvNgDQ51kWx721ZwULPULUQNeva48Fpliw5vAA7VTfY7
         q0meiOt4g6NDwOixjQW20vAROSUw0Qfa8UOOpPNSwrRYwQ5NJW0IORbDaLUKMFXDlA28
         d1KEH1BzwBCwjWrwo5WJFs4L1criFT8dvEIJWxzvMi+01f318uXKsUfFvPcfj+OVryy9
         DfTRh/KWNASA81hL5gCXJUVoGrJx2JnSgqvTBIMBMbptW5P9aVIOUZkLzXnUeY+lMbra
         gqQCkq/PjKpiwl4Ix1emzEZU2tiKlYlFCI4c7/2dnwbuL/+/tlbrXXXSFAM1rGXisoX1
         48pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858622; x=1798463422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0gJbYpaHg=;
        b=UgpknTyfVSpZH2xsMW4K9tCuOB+3qxiazFV/X8g4w1mwffDBF3H70QOW24vx8cYBmC
         fXn9vP9xaGFsbCsmwecrdAwmF77qOH9vYLaylkFDmMMRZvpdh4EFcFBFj652D6E/4heZ
         FREaycATYD2MRlYk8mfezsX0hu9KG6E7j9AY5icKTwDDCV6gCrQM2QBU6+aJK6XsVRUT
         m7qwKw5mSmqbK14kd5Cj3T/xAQ23R1e2FTdLZ2Ng4Wgx1j2JLp77j0VH3OqGMU7b1W2S
         g6PvfmmUMTPpkYP3cebKgk0jaxY0P2T2Iv63HPOIgpac9MNlCYmYEsmaxhuR+YW7+ACx
         M9xw==
X-Forwarded-Encrypted: i=1; AL+hErE+8daMAqN/uvEo2n+aeFhzkYGtMAs8ZHbujNeBScAaecQGEZ8TT+t050D41PYjDTE31nJigKO6F8xm@vger.kernel.org
X-Gm-Message-State: AB4q+uG8dzq+3PjSF+1aIwKz/vSoZfr9i8H5JDiiXjJoISppuXCG1pV/
	q0bEbeJFQKRSbckvFsEUMmgJkMg4H+DRrwyCYd3jVIFZiWzqbUg0sC1/yQl4/fdmnIVX3uCWqyL
	UMiToyIXcALXJonIpj7IUls65IvTQHRHiyG4DUEeUVfmzwplTdRKc2MeozqCHnn9P
X-Gm-Gg: AZFdTZcNt0adWx4TSrtU0gTAZ6hEYlXT8R7p/GZKFFatDScufA+fzM1fI99TMAj8D7s
	uPSm8+C+tz1mZLUF4knRjLwby2/MUNhyX5MTazfoC86D3RwA7uJnceOm/ba8QLPAQMdBcQqE8XL
	dchkIaumsZE7tXZxB6vlFRrlF8NCrZ9TgkLXwY2LDVAQx/I1gFH0WkIO4ZF9sAcpkt8z4hHK5Ya
	xDKmaFFjFdsCoKFh9Z18pRZY9JfTITSqBrg+UGaQq6B774Sh84qZcfdJZ1oSJ2mZRO9nEEWZqOs
	LXxxKPYSqCiFr6iUEnwntKS03bU+XJVnJTNCedzZPDWdmpZOGrsVHq+eYmlAgYHxfOeASus17DN
	9XTrZWLUeVN5lnUTvc54yT7Ja1OqP6yacekwULwHG/UL58T6ehTF0FF7Gd71YDu33bpQVbvRszR
	IjvIxQDBKcECcCdyxpGzXkae1RQeJ2x/BXLei0yHvVD6E=
X-Received: by 2002:a05:7300:324e:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a9a0d3a82mr9994681eec.8.1797858621908;
        Mon, 21 Dec 2026 05:10:21 -0800 (PST)
X-Received: by 2002:a05:7300:324e:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a9a0d3a82mr9994643eec.8.1797858621240;
        Mon, 21 Dec 2026 05:10:21 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:20 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 21:10:04 +0800
Message-ID: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX2aqlCQ15Y/Jh
 SYgf5QVQmnpOL40j0EXhSWznV1RwvwvcFHN4ALyvvS7ASd0R01SPw48erMKk4waPwnP/rfR+U5i
 OvrJBuEmZ/XA7dhvHutFmW+9ocHumws=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXztQjhHR+qtzp
 1F9utuT2LkeVOgkIqDeGRrqt2xRke/aaE4ciYhdBjPPI1B3/+wV6HPrhQuF6i6Thu/xQLzl6JNE
 PQBuL5zISJJfftrqK9zpWW0n9I2VDFHoeTeUrzKomLV6b5qafy6jceMmpTKnDjLMHIP+1NzXvUb
 gNmx7Yyml3UZAj7W3f9eilGgNe1jOAmt3RfkMGiOh5p8WZS9TXB+4VoRCBaGRe8T/yU7SHt8s4r
 rX+Q2eOOGsehRpfYHBRAwP5X7E6iKa66zsumvQ4zFjdMZyZu6CSud4QryMBx7OHVYe/zi3UVzJp
 erO/8/AYFMmB++ocdq4TWIFdddVFXoJBxpR+fJq91BCkzjYBCoDGt58E+UVz1E2uzzUbWDd27dZ
 88Oz/tsHPU1lfRVwUXCh8+1G9UzjTipew9evoJI+UUfgc9YuqnilcmT0IDNsqtongqjLL+Vhc6u
 wUz0rYW5iBbVbzPA7jQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29253f cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q38M8PDQnMUN1sKdf7MA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: Oi4sCnNjn-Pg8fyi-4TBLh0GMN5Q7_qS
X-Proofpoint-ORIG-GUID: Oi4sCnNjn-Pg8fyi-4TBLh0GMN5Q7_qS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
resources owned by ADSP0, which the remoteproc driver handles from the
per-instance compatibles, so no extra DT property is needed.

Dependencies:
- [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
  https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
- [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
  https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/
- [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
  https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com/

Changes in v3:
- Add ADSP1/2 SMMU mapping in EL2 overlay
- Link to v2: https://lore.kernel.org/all/20261221042122.589741-1-shengchao.guo@oss.qualcomm.com/

Changes in v2:
- Use hex unit addresses and reg values for ADSP1 compute-cb nodes (Ekansh)
- Disable ADSP2 remoteproc and its SMP2P node in nord-sku-ad.dtsi, as
  ADSP2 is not available on "AD" SKUs
- Link to v1: https://lore.kernel.org/all/20261201091727.415871-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
  arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
  arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc

 arch/arm64/boot/dts/qcom/nord-el2.dtso        |   8 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   |  22 ++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  14 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  14 ++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     |   8 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 220 ++++++++++++++++++
 6 files changed, 286 insertions(+)

-- 
2.43.0

