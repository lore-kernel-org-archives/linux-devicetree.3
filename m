Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003676;
	b=RoMeHA9O0jZb+BkKvCmiOkcJYbKb8A2l/Pkj5WhXaf9GeREGMcNb49AUtszG6IXsH4Ct
	 HfynlJtj5Cwj+zaxWTOmHs89ipDeAy7Pl61/xeyv52otYgezCcbvhU/sIKo0CP16ZKsYC
	 5h6Kkz7+kZ3XhfKUM8R3sIWCEJCslJcUbWzfcfiPspPvDiQgmg/SrMz7qV9BWIPiLaT9l
	 T/LaMWffO0bB/ykKWw0AdHzwJ+NT7/fEoLDuAgLsWWm/FRebzG2Xem9blNrxp+f/WLPAR
	 9q9Vg07h85D5iZGJFmzL3M4hcU451pTH+wm/16eQC1I7ojn488//ZykJU2W4stWfM9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6WLOJUhbbmGfw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=;
	b=2BbQJeH+VZSY0gqV3YN0p5owxh7VlJ+qNUigUn/pEDtWVJKrgwHoqdTpHNomo155vXer
	 2k3jmt+uYcju5nZY5nOQJzOybKXUcvEib/tuy+iO2NCFQw7YnIasniNvYSqc2Ll4v2vpQ
	 hPt1ZJHxJJD5ZBbS8nzo8/PTog70peg6V2JurgKQgeOVoff9yaeMiJVzZyUg99iiwFsE3
	 0x/WsfF4EVaRtx4iFn/L4IZcUz5m+szZYlILm3vsmipNrGJJFIekFNTMli6comexa2kKQ
	 04JYDKGxD8O+MttUDN3Njhn62fxFF7rKKYv54WnNOdmW56ZjXv6bqf0MFmjQictHsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlDAZAGw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AGj6fYli;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFADA606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFADA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlDAZAGw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AGj6fYli
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvWcP3775391
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:41:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6WLOJUhbbmG
	fw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=; b=hlDAZAGwtzpusc7oxHbDcxDzI0c
	uL2l1ePhqqJ/SHaLIzRCPZ05uabak8gdOlwnx8V4i3BCN/nw2rgM5Efvo8E5iaKW
	mikIv0aX9hV38ZIwUDnvu2mHbLbYQbzwrRZXMZUQZQC+kbuyj1Vc3FOZftWw6Y4p
	6Vu3Fe2NnjqDTBE0ex3+uTQkT6J+PJoaNcM0/6QaaDcXUNXzayfsqixYtXsu0OS7
	g8UXOaZgu3M4oGKBX2MmI5+2pccuhhamQbu97NqnHa7bfCcPpTTmKz9gRl7PqP2X
	Nqz+KDnr4paAvTiZmqKk7ycfH3dSzSW2qL0L0fs79zcEtjtojFnqVuZDmRw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3p54-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:41:14 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so969417a91.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003674; x=1797608474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WLOJUhbbmGfw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=;
        b=AGj6fYliBm24XLHiRZcVJ4sJb9NIf8EhjlsWZHWyNRhWsvBRiNh1vDyXoRcTIKIWgb
         6e8sz0N6PWAJivl7zM+qbArHmim7UY+ip0PRjQ/9SNNJSpGH7WoW/1NEGR6TizRsCVED
         sxkitrveTB6PA9KI20dFrkXQNj6tSRGbVo/l3O1/PC6F5/j0y7YsDsknSUydif079xLb
         W0/Zgna8Avhu6t4+Epb50LyrnCZUw3aIdxJPFbTGgtgL3T6QN0e6rRNWvXYU4d+y3EOT
         33DlBzJsgSoxWWNYMJTV0dmHKe2Sav7Lolbp5kcl5bCP2qacYum6JARP6ieAdqH5XIA+
         gW9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003674; x=1797608474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6WLOJUhbbmGfw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=;
        b=jF+j4lSxbaqsOypn4EdVHG3wauekJUc6AgTSkULzkJvbJ26Y9xZknEbN5x5i6J//xt
         YNi6/liGU9XYLPo9ttSIkUHKsZzBLGkMSo5oiyJW6OXMeZb4PQgrTNzyjNP0SB9sDbSj
         //zclcfj5FG8ijNxjJXxMwOCjDeGoXSZB0V+NhMn4c+8nIn9vBon4cPsmtbFpotadyaj
         JX0CY9BPcq7IAN1SGuv7D42lZk0/cSh11LBO97R/6Z+1M4P0cv7yq8lSSE7AmJpJT+sa
         p80jV4KtqRtgaKTQId/RIJA6cqth4IiePqwTwEyYDnm3fdsfZ/dsIgrG7Y93yIz65q+E
         fE5Q==
X-Forwarded-Encrypted: i=1; AL+hErH//5WNaqgMmzzm3DGjtM6LRqCASI1ZPk+tBwuEjixgS0z8dGDV/o86SyCB8uymzth3Gyqxrk1dOKgf@vger.kernel.org
X-Gm-Message-State: AB4q+uFoayABW/jUL5W1VotIINvdAIEpNWn7lBXJk1WQE8jnpiflHXGs
	yOMYVXtw8vCN/4sbE1RQan0L+zsQ+7EHMCqcq+CCoSjFQgvo2ab6oLooXYncGf68e+yjI4Ghy34
	Msu7ahI1Lh2Qc8ZGPDvCpt3DBGW7UWmhwB60546UIflUn31CyAbbSea+G5LXh8HW6
X-Gm-Gg: AZFdTZfaN1iMEqYQOt47pHQPVOMCDqut5gIalj0o36k6PkFh+nMlNwJJeLiE9cqiwcQ
	dKWdvgmOrySTvrMJar6nyJGjnGvPtea8wGqfthg14NViqBYGhufEpsGeomY3LEihKJJMUNfe65p
	wdR2CYKApLMUHh6LPJvTuvLwxMMFbj+xfISak/l4zOLbKPDRslt63vQ3Q339z9ysHXszQJqwJ8b
	nxcWBc8ksSd1jCRgFKvJpEJRrt+nyoCnd/Ree2KcfgzS/4Cq8KJVC3B+Qesl5DdlUYuRpeAchH7
	b94EVD558gutIUGtjHDDM43zHK8tGDou5ajpl0n/VCYngLDwPcCdhvmaEqg7jkESRL46mfZl46l
	vHKQ5NIM8YcIIYZphpjttJQJGR7nIwENl7FZqmSDeNBhgO5mD1dkVw/asaoRfbQOeWy2zDoMAvn
	anD3/hV/x4OSjgju4Ai2jLhCkoNg662ZSaQpZ1Yk0WfGF067+EcTSN11d9
X-Received: by 2002:a17:90b:2e03:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8ba801df0mr2516200a91.25.1797003673776;
        Fri, 11 Dec 2026 07:41:13 -0800 (PST)
X-Received: by 2002:a17:90b:2e03:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8ba801df0mr2516170a91.25.1797003673194;
        Fri, 11 Dec 2026 07:41:13 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm4158904a91.4.2026.12.11.07.41.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:41:12 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 0/3] arm64: dts: qcom: Add Qualcomm Seca SoC and Seca Ride board
Date: Fri, 11 Dec 2026 21:11:07 +0530
Message-ID: <20261211154107.1309815-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX+6AIW10IpZ7B
 qK9xfG91jPvz3siR5xCOprB3bqC9o89MDNRiikALn7Qsa+GA/9G7CWciJ7Catf91Ex5o02ZIlaX
 h+y0Dn51bYpryeY9wUE6s/JbVWw764UAi6KwKLIY6IE/OR8u7wdORO1mPaQ1+RPolDPXHTUbNis
 GiFJgDrD+b/auwhaDdbGUKLlus5q+vRUBXA0B9DiTFiEi+zLl9N8HIaajcPfmcfxlUqKoyV5/TT
 VbQNE245AFKXeKlIgRpQFPHnOh8Fe6bezJgrsirlfU/YLh/PPhX//Dy6sJcsb5iWQtem3b0E967
 aaPBj/8cehf9bLbrExBI5saJiQ+ZDre+XWDq5dJqKUJLjntCsczXBc/Sg6eKFwr+XJN6qxfsT3C
 di1RvWUfjGmw7fDiYfqQfT1K7JZOHpq6VGllhkqtpnSberlsqATKhV2eK0FJpag3tIb/Uv9LNNV
 5bNlMPikWbbalp32Iyg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c199a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=vwfMB_MLqyGY4CPKKY0A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: w3yOJ1ipNtQEinpSpxM8S2rRCzRuzVaf
X-Proofpoint-GUID: w3yOJ1ipNtQEinpSpxM8S2rRCzRuzVaf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX/phc1L6pmxDX
 xbG2JduEcHFoapkllGmUmWSk6Q/df3dA/SH6Am9yHJxEWG75TP3vcV+W7/vi3Up4MitA72vK9DZ
 Wms/qyAcSxiIfe1ynFp8iK+bk/Lz3YU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

Superseded by v2, posted by Bartosz, please drop this one:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Yadu
