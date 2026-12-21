Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842159;
	b=TNDXH/cj9LLULYHOEMqp7NJS9iPArIUv4eXoCoZrq5KUVfYNUX3vfSVgWqa3CUTa85Gv
	 kJi2VLUywUZOiez6JantpOf6U9v/YQDdEdq6gzrw4kbATjTpzP4gQRUjdRdsD98YV5X9G
	 JY+4o5VmPFHqZ9AulK6EU6s+khoJbxN2IYoSI6iAse3Xrq4uOXZxZPxGHDt2+LMJN0XA0
	 Eafis5mnL3RoXObkQKznQ2qAqF7NiXUA+chyIzt+g180qjRB85cD22htUPMo64/TMKBHa
	 WA/Ngj+jVqLr8sZAK1Bx9Kb+uCCJOsuSZEcbE/fBwY+n+OHdMSuyXXPxDDz+M7WGdCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bddCaLmn1vIpsVJFs1FuwLPa4416n9Hh5yCXw6PgxZ0=;
	b=nkEsSGN1oAnFI7iksAfRlNHbveS5uCJcDxnc62d3Lf7lM5CRE4yu4+Ahqmf0b39lzCR9
	 hHjcNGM76FQmFZ7rzqS38+7fUh+0zkz2HxaYtRyjY9MJs4HcxV3xtCAYje4a4uE7UdGAe
	 MDBOTUrZHqdUrsrPGsvpaL1f3noe8cVf+1ysMSk/9KsDO8GUQY0bsi0YqzWHsIis2Dtzw
	 WTwk2dxYl/37kKKj896u96qrTbY4St4Y42b8sFdczeONe/uIVRfIYERloepOINk8cJ0/b
	 eUaLuvyWnIe4dUOyc7W6wFbgdvrHXZl5OCSag2xi9aagas1HQTGnRYzJxiQ0cRj5vOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q6O+KAHr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIiG33Bk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70751606A33F
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70751606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q6O+KAHr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIiG33Bk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pI4l783926
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bddCaLmn1vIpsVJFs1FuwL
	Pa4416n9Hh5yCXw6PgxZ0=; b=Q6O+KAHrWibR8FfsEyP+wcnNaFKXFpwvviHjzV
	CsUxzVaN00RKpHleRCVw7hXdT8L/M3XKSaBsRAZMLwbbF9d5Z7IBgCQG3bl+OSHC
	DagryUJ+QgIqo99i9G4Q0SGGRN6oviUXjXTywzaVZAZXERViHAMBBzC4iBaf75IJ
	IGT8Dm55Udi1He3xdeInTsN8J5Vcep659LVg2NAQ6SC0ycd2ZbhNHzIF3+OB3jLC
	y5khzOSV5jBAzqA+WyCkuhJWnUl6lmdd/+GdUxWMeednGZevpDp2DSKRlVdIOXj1
	LasFN88KfIDHBYGMHwQyZQvKWbZCZOVHN8cRkIKCc0O5XfQA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79w6s7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b562a8eso294984385a.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842157; x=1798446957; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bddCaLmn1vIpsVJFs1FuwLPa4416n9Hh5yCXw6PgxZ0=;
        b=RIiG33Bk/OcoNJW60VcIY4fQoFeYW3JkqMj6zHswM76NOl6ECACgwB7wpFZLG8Sqhy
         kSHcsVXD67Z6fpLHeobTGWq6OkH+6OAHBAYoQH4pdhI1ZryapGvBtZoWHK03qxMEHgjq
         PpSpnL62hJbn6+D40mjz/DOk5XS3G429Zp9oisltzaJuM870OQHL9X+W37lPrskH2Bx/
         zMXovhmZ4jYWfJJxLcfqa4rmNXriCdaYrQ+I50r+gpUME6p3aQOuyUD3qoIzBdCeo32x
         lvSZhtKU1B2X1J7pRW9jQUB888HmSQiMl4GL4oqw1/I6mFd7N0/2udQ8lJ7Wdnldwzoq
         CrAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842157; x=1798446957;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bddCaLmn1vIpsVJFs1FuwLPa4416n9Hh5yCXw6PgxZ0=;
        b=KML5Tog/+1C+ElaJmwc2LVrbal5IlX+pqu/FABtbWzpvXxAnum7cBaVHVdNZikMBYz
         7sRIBzyoMt98ArykEOSFiP7IBeu3+jXva6ZbYzqtKz+AAp96lacfRkMaTnQJTxk68qrQ
         IJc2aTjRPT0+Sp5pjEelrBQVSkFbCKWi80xZKvXIJFSNM1NvPOTCPNMp3uaxgS/mHOHv
         IKHuzaySlYY+OMFhxpk4eiEpJRjimimdIcnwoSmKAZrHjsk4ryXseQ/IxA8SriO0bwcp
         0KpLttdIMzjyUaVoF5bbC9BkzPkO9qFvA/ijW+TFjKzjIRMTOobCDNHQMVZl+lRAvGan
         gIaw==
X-Forwarded-Encrypted: i=1; AL+hErEYGkDEEebQ2gb5ekG0c3ODhIGEhOgf1jf8CX+mP49A+ZJVX+XNFaxdj/tsyvbwEZEpNCg/rLwscJJE@vger.kernel.org
X-Gm-Message-State: AB4q+uHmp23AE66reJivRzNl3MnokplAW4tY+Oksq3xIL46vi+HprUwL
	8FEKHHjvIaPHVhBtfHEixnMAvHo4fgpKIwJfnCREBD7Rp13OgigVV+x91Dgo265hMJ4UD/tHpDn
	kjKVedGp/09ogyIDv/ep/a1dDXksS4kNe+ekJCJ3AIDKQIpNCJkNmyaIRo/q/Ub0E
X-Gm-Gg: AZFdTZcC3iSIcRSirg5T78n5l1lPr1LL1hqnCtteNYDyek7T14u96jio2sN+nKLzumb
	R0LSJRRkjDs+21zh65bOXGD4rC7pPyIrhqZAMmIKn4Tkx87WZxywxZoIXL1ZRP3xdAJO7GjmEim
	gPqRigl5ESAXG/tIfQBIBP1wOoJsnSs9xDf0/UPLBVGHKOOaVjDCxUi54Uq+j4qERXlyyrE66r9
	AcGrpbtRf8F64dlnxE1UZPNrv4bNwxemWK+2hw0w676Q37ShaFioAi7eZpjY+lE74iuGpoH1MAR
	awIp/mnOKKRYQouVrfFgXUVrNZW642ZLJKXs2sb2uq9v6LIEL9Qak8y68XFAKN9BzYnFbB3wJX7
	luCpRWi8t81ZJ8ZLc/EEwGV+oQgpAbFajz9XegEo+QwYqq2Ho11nsMj+L69E2mST4biKnbVShwW
	3B75MS
X-Received: by 2002:a05:620a:4594:b0:94e:ec0e:b508 with SMTP id af79cd13be357-951dd4c0e37mr1322959185a.22.1797842156853;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
X-Received: by 2002:a05:620a:4594:b0:94e:ec0e:b508 with SMTP id af79cd13be357-951dd4c0e37mr1322955185a.22.1797842156300;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ebeasm153644366b.78.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH 0/4] clk: samsung: Number of clocks cleanup
Date: Mon, 21 Dec 2026 09:35:42 +0100
Message-Id: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz1iqLcHAVVCHkBgwtGkVQ1UJc
 XcCjG/4fwOTpGLQFBsk+anpJ2ZQWYAfXRwENWQDP7gmZkL/mtHc29Y4YEwnDV0nnihU3LsAufw
 m6fV/XdvnbVu7SfxyrmDfD7zKfY93AAAA
X-Change-ID: 20261221-clk-samsung-nr-clks-abec11d52fad
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=10p48pqvpXGrXgEDuzv9lnh105O58Qngctu06MNUqog=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTij77dkqdN0Vgm3tEmaOu3kgzpo+UOpNmFI
 RVoUCLRAI6JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk4gAKCRDBN2bmhouD
 18COD/9GoOH3hsn6TujubIzaDcpzQTF6GieQ2wWSQbbhqEi9+mDp4gRP9z4AmJhXZPeyl4JDqvC
 UrKQWS4z6Ww/89XHSnrbEZQ+jHc9i6bz+e1VLqMDlmKjDYySd4z2s0sN+NCI5o0qiGslAyfeISH
 tntS9rV7nEH5mltK7jMYgbygG8v57LOJDAbcXtTsUdvCxIjLKxp5xedC+VxJwZFI5aB4csjZOvt
 Z8Ztp2Qb876nMIGR0lRnyFtMoOmtmVTmfBTymSuNl0LwXVHL1+N792XQVejdaFz75ekVVc81py3
 23kr0eV2GAjcGbDr5erHsFM1CQ6xjqrrmiEr4QXG3+e9G7u+oKgrex3xmAoQV35J8xydv+9dI/a
 KsJU0CswacrvahmoDbIryd8RN4sgXnG5ImbvFT4F+M2xFcqQMJ6Ej8tl0i8A133umytETEVALm0
 u7XH5bZKPT2khpS9MnMNmK2CjDKzU1W3/o2fpnZ3kQVAAN/Hbc4QOzxkDM09u/6SeumAREVUOJY
 jdnvQRVLUhFQblIFwVuplmEHLAx6vzxI0JAqHUOkMJfK2bmbCcY35pq1ifr9/cetA2vqMO7mN82
 EIPHIFeaaHWx8yTCYx8diNqqbdfSFnYjPC3Ke+RH1XoeadBdlZMXPLc6uNhwiMasKx1Eoht4le7
 Bkv3bZZiZI3Bk0A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXyzX7puaPCRhU
 LC+DXjxYcv5n4yUsM6j6Sd3/NHt0sZxyCJ+IBEd5AnQuL28TD0Tl8wUgQq1gVEOk/v5k1H8oJzi
 F3hZ/yDc1BY9npaj//yB5tF62QUzkx0=
X-Proofpoint-GUID: 9vlCPPot0BPa1eCYL1J4q5hFoTG_n88y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXx3ArVLdQTfs4
 WY8Zuqb0FREkfIrMlD/I1BHnLc99xArbIId1dcn/5+1fBPMsSvTNRUUYCFxC/KqrxUK5tEC3zu7
 pMGsVMnj+TSuoD5QXWYz0pxG/FiThbGIsDNltdcfbbwCPv9FBo7nG294do6+a7Yvhh/TNScLtDw
 ZbqdEQsTJvgo3Ey753Am9tZHUGve7nekFFN44/emJUZEKk6g4ryZ9y8Sqwo/6OwQ7Vx2vNMhw8Z
 cvUdmk7nBVIgepGZR5JaSZBKat4nBuhZhPeo/s8S6hoRaqZuujvr8O6FzDEx+2qlGchpvBrdHWN
 gwtUgFUJJgBKXMDB5tjr3WCb4OCPtyWTzB4jv3CPLomn0pLSxQJW7pHZOzyX/ReVAQ596hJO8KF
 oujjFCwYscaQ73PMwrAOhqS7woShoCX214PrNZcrNEh2aQSw0nv5f4uT+1s8Nl3jbo2kaqGbO3N
 IEuxyndkGxpXhbG8Iog==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28e4ed cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=He-TL0Pc1VuDpZjsiZoA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 9vlCPPot0BPa1eCYL1J4q5hFoTG_n88y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

I removed from the bindings all defines for number of clocks, but
apparently not everywhere. Few left-overs.

Best regards,
Krzysztof

---
Krzysztof Kozlowski (4):
      clk: samsung: exynos7: Do not define number of clocks in bindings
      clk: samsung: exynos7870: Do not define number of clocks in bindings
      dt-bindings: clock: samsung: Remove define with number of clocks
      dt-bindings: clock: exynos850: Remove unused DPU_NR_CLK

 drivers/clk/samsung/clk-exynos7.c                  | 35 +++++++++++++++-------
 drivers/clk/samsung/clk-exynos7870.c               | 23 +++++++++-----
 include/dt-bindings/clock/exynos7-clk.h            | 12 +-------
 include/dt-bindings/clock/exynos850.h              |  1 -
 include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -----
 5 files changed, 41 insertions(+), 37 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261221-clk-samsung-nr-clks-abec11d52fad

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

