Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912582;
	b=mwJeLFEq8KoofnlAeVcgYJoOf/t5tl4RdWzmsIOqNtqbj13ASkqwMSCacwJoZpkV/8i8
	 YdZ8l5x2Mlw371h07KDCB23ZOtDvYYFiLCBP2AYlV8FQTBgOISh02Tl/P2ohZLJaPXr7B
	 RnRm3BJuvIeCBW4ScQDA0jPsQD3ix2PDhgP/IsWqSXPsXPPrMM9011y18q5C2KwHL5V90
	 EfwgjdFq249dJKRjbkXwKfgBhDA9CFuMxozCfHxJ63kf34Ya7VIROn6kbw1aNhbNouEpj
	 lSFzyMgeMjGe7elVreV2cKH03Qcp/Ctt13P88RxELfLOhpwQdfThnFsRqy8l6Aeq0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
	b=1XkpGqQBrZxIGYIc9UIf4OemooWu+czk4IYshdC+pcvobEVbZYgC3CwcGFMcF1+9Oq0g
	 6BwXe1XZHNvxhIFCzbOl/IwzhtRTk1oiQqkSw8wuQ8u0XrLJJc3iY07+bBsfzMbOIvYfZ
	 5NqvpvOZWP9LtOY3uVTrLmTVbjhuJqWZX5mwLB2mh1w2uLE+g9ahqB1uGJZZbyyBvlSvL
	 sg3uwhjtO92wzX3Tg/w2hoAhmZMHrC3akUT9NvkGxUiWGJ/atx5RctpaSYA5pmJ8ZFn6Y
	 myU0cBITOOxvRPFGK4iRCgmqWEej6wzTYMCdV2KkbIvBIKTTZftfWhv46F/m42sbiDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTGdztvM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7lGz8ut;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE97606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE97606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTGdztvM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7lGz8ut
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9oIlE3562717
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=; b=MTGdztvMPbMaHuPD
	8vNWtC62LmvSVTbf1tnCVx0it3UM2BWGZuGhxQLSTz67sm4KbonqK9xeWOlF2wVz
	rMWOcH3mCZMJVXeWOIRfZIxKUeWKsVgqaT9c9VUAz2tA4W+MK9mANtmipNePTQ6b
	+ZTyAjOwxawyivQ5lUmVE6uFFisPc4ml44b6w6+1/9buOfRiCNNzOFnoIg7SsBWX
	F1clo9Ei3sTPVq/f3aHjeSpAGwqHCg4WyCxUIVG1VhfdERtPYIPloEfVdh03Y0ok
	ZcLuF/vlP3147cFE/D/+i5qqQWmMhVAXgOtHhoANtXrGNFsjlnkgeN32ZMMG+404
	3n2g1w==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpurch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4bfc0b441so29379377b3.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912579; x=1797517379; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
        b=X7lGz8ut4j4YDiVG7wqG5jyg+PLXk9C/r6qmU4LogbKLn65NV5D5AMPoAkcvCScsvQ
         ioHArmIT1sHM+RNssPiCM8okutNSC4rbNE1bdR62IEvGxdJciZoiOIe9/XZKJPdt19v3
         8DZZsVCa4LKwyvFQbZ16j+UHozR2mcrxzKRKGN8WSU+nsGsR81gozsoUBHXi+fBxbTjW
         2D/aF4o9ZPZONKq/p1wmBKNeIjfCB8yukUSsOUnMZw47DZWqB7VIMgBkeEBIggMryiR+
         l2FpPL/IOx+Vv6bM3XL//H6z2GPr3yXfMF+TdZTuRyMAyAeWyecsVa3QL6cjmcr1f2hM
         Ynzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912579; x=1797517379;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
        b=mlGeELIV9q4r3lx3pvSr3pkZClqFhymicPyxD5IPQh02ZWH4Xs/6cJKch3H2IG9tkm
         SfrKIbTsNPnivuNkehtbdQzMvauS55PS/lLSUk8qmIJVX4kI51sMCtFD+Js3ZfD1F72p
         coGD9bXmeLRJVN0BogpWKmtBNE9iVro+Gq6Y/CPjquFFd37wKrCXlvaf0eW/KQpbi+SD
         /6Y1HR5eWsCLCPcZ67U332Gs69DhVAdMo9uLC++Nptjqg8Bf65f8sJYbZmOR7gY3nwRu
         d9S7W2JgekDdgMwjW7azDFqR7eB/qU9oQGE/hi4G4rC7KhJu+jJTkY/YYSxjwTNVhQl/
         Zt4A==
X-Forwarded-Encrypted: i=1; AL+hErGT6k610+NSl49MdEeFopIi0sQZa3F82KRctXf2Quctf0kEcDn327+PyGHHuOqzxe2yoKeTqWiii9tp@vger.kernel.org
X-Gm-Message-State: APuU4Z+ItymwpPmckj0sQLcmls11922x0waM3e4PxcKqdF4vkUnmpFEc
	yRBK9RVLWYYg6b5adUQFH1QSPvDqqHqubyLvLsMQmdvF9cqxaO4cWFhNJ1pd/g74DOuyVEI/C+h
	pyF5gcWQljiWnv6eehAOMEqR/aLexiPbTL6AzohAmP1ZXQRudoV8oiLOTQqA/wPF4
X-Gm-Gg: AZFdTZfw2pJEisYRAhBkbjMwRJWiY0rZgaHbK5sW9aKbLcKRMUUNXzapkZziYr+zR5L
	77HdVKeOydQ2WESzSQgxtDepawZ3KZsELAbz4q34iT1IxIFN5dNM9fRobfoGH6c5CyPtnSKvccn
	lCOkNQpJba9CAkL0N4NPytfuSFfnXLicMxEVeFPcvdM1AkVIh1WuJW+hYkWldTsBHJ2vlmAC2DH
	tT1HYOfLH5ndL179NTfyPy3VH12tq/e0DAaeM6sPTrl3C1NiojrqoKRAXhg3K0izpvTCs7ZJ/DF
	CwBJCLY6kcEqxWvzFfT4ba3Gna6y2p37UNLdSAwIg0Lj7m514/jJXJXmKhJYK+FXDKO12ZKhFfB
	t9VjDumrrSbdnk+QizEfCJVPuXBh2zSDWRf213D78+MF6xajV5FJOh/+HOfsoOCvDsDT3c8kr7X
	izznQE2vjAdUOCMBGfcQyU6IXK1+QcJDprnNz56iKJ4umO
X-Received: by 2002:a05:690c:8:b0:8b4:deb1:4b0d with SMTP id 00721157ae682-8b735884bc9mr36851897b3.8.1796912579085;
        Thu, 10 Dec 2026 06:22:59 -0800 (PST)
X-Received: by 2002:a05:690c:8:b0:8b4:deb1:4b0d with SMTP id 00721157ae682-8b735884bc9mr36851677b3.8.1796912578457;
        Thu, 10 Dec 2026 06:22:58 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366cc74esm24539717b3.32.2026.12.10.06.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:22:57 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
In-Reply-To: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:22:56 -0000
Message-ID: <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX1B6QNrK+lD4r
 duEl3kTnhYDlWbaAEvTCcZgmEKz5SL0YhkNFU3PiRMp6AgQz6QxNmCUa83FDLsPzDSAb1acmg/u
 uJkkYjiz6RQ5LBP0JJJHUOqojht8Y0k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX+IkndB+lTvCq
 2oNEjcN+sZBLjOFySo3ewvxvMw31wNjwW72Stt58LofGXNEwF/Uq4kdtQe1p8gPw4iE1B0pXik5
 MJ4DgaIL8BdS+uchAocJn0fSs9K29qh8i2ts8/gyV88CLP1m4v47NU+MSxP84M6sVXWKOVHc+Wg
 7CgxyNIFAdunv8ap/TkmzALIUlQSmZLwNRHX3rtkldliIi6k2ucVs4aIrrBFN4CW5nrU62wLdmR
 IFIRj6mHPUUOuUETBmKiapbXZtob4smqjhn7WEcJZew+mqysyZtQW0pC0v+S6+SzPdGBeqOADCd
 ucrzaf8ZeOcgv80PUanfwnKnw4lGjdSA4dRKjKBRLUvLY1Wsdyq/+PH56qbw2szUG2yIWybsAbN
 UyTTE6oB2+39ZANNdFgASMxBrFlnzS965X/UPV8vTZIkgPN1h4kcPP7HPs6c/3en1PiKMFuhhHd
 X32BIUvFhPYo4b2ZENg==
X-Proofpoint-ORIG-GUID: MVDBBvJEW5_CBCEmT4P6sfJowYLMGRcv
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1ab5c4 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=orrYEcdjCWz63NzwMQgA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-GUID: MVDBBvJEW5_CBCEmT4P6sfJowYLMGRcv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1011 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
> Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
> This series adds Camera Subsystem (CAMSS) support for the Qualcomm
> Hawi and Maili SoC's.

Tested on the Maili MTP on next-20261202 with this series, the CSI-2
PHY/CCI v6 series and the Maili camcc and CAMSS nodes from September
updated to these bindings ("qcom,maili-camss" with the Hawi fallback).
CAMSS probes with 5 CSID, 5 VFE, 3 TPG and CSIPHY2, and TPG0 -> CSID0 ->
VFE0 RDI0 captures 1920x1080 SBGGR8 with the incrementing, alternating
and colour bar patterns as expected. The CSIPHY and sensor path, the
lite blocks and the CSID clock scaling were not exercised.

Is a respin of the Maili camcc and CAMSS DT planned on top of v6? The
September version no longer matches these bindings (top region, node
name, tpg and csiphy_rx names).

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Maili MTP (TPG)
