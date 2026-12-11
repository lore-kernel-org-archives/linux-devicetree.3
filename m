Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999451;
	b=WM3/y0UG77x3hx3DFua+i2lVmOQF5crTEpJ0heMTp2OmwhmXZTqNkKxFUYERzCQ1bvYm
	 8AV+0PlkYQuNMYU5o99mcbEIpa7FYbIJOLg5EYHL9L4jaOCKp+zR8azfQCv4mSkfpqDHN
	 i1Ankb4/LTqmUpAQIiE+Y/5lzc9hRZ5n1N/0V8Sw+fec0gE9RPCu4xCmaPeRwwkeM7d0c
	 byhdOUNlcc7o7Zd6A1G/GXABoWMYoKIHEVWps+pLa0qf7lAPl+m9B7Eml6m9Po3aK+SWC
	 D2I5r+/qUx3NmGwlXwP9G2LObOrHEnETmi3njK2ShlmcGed0G+G3oyKXuPw9NuRgqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
	b=QxGZxpjaB6S8NgYLvMVP4umQwxT46vfy6KJfEFVJf+gkVuMOTUtZpEiRKYT7D/mJLXg2
	 L0W/dH6KJk1IGcv7LA97vt6Ky3PGdyODM06oPIp4YGHUQKL3kj11GkMT4h3UQpGfgAI+r
	 8zln+8pi/59LJbQ8pHibPZf5Byqgh6S+pVRs+ZqTqGCRJDewZuMST8yn/eveW932M89Rm
	 gDXkP1gHkmK29E8Qzm3GAvIAN5jM0erojs4cwEK/DtFoIVf2LYns0rJWuIxuVWzriCPcy
	 U64RJNjI8Nj8zG7eM7t8+w8Y1vg7x7bcdhYco5h6n+Y61nhuo2EGhfiwdB8Ti+z27/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOVqjpxy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PD09iWL4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940C5606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 940C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOVqjpxy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PD09iWL4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pR5A3405958
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:30:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=i/KjR3XlimM
	Ha+GMxY7miVAaf0hguwki2xaR+FxLO6Y=; b=SOVqjpxyc01Le+vSO0iFGCDTqaS
	005RlOJT8O+zFHwZ0qZWjP4rq3as4xpAJ/SrquJMmITTP6I3iVgwR+IhKHxOfciD
	x0b8DhyRRCIoZFGfuucwrGnFbSdgYxaF1zIes4Vk7QfbpuiyDMa4SUQfGNChi8xF
	eDIgYvZGgvBtlVNKAFFxDTD5L1uvHnWGi5sNTekWkVIGCI3Y4fPXMD844Q36fc74
	Ut5YxVN7Z64hO7KC8+2e4hjiRnCpRYv7GpFhXKy1IWNV7PiZpMMbWwize1+0LkXw
	cBemDiY8gUf7DSscHq7lYprN0IV20n7nCN/mX8qQQQoz16pGgoxCYcyrxsw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbav8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:30:49 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce14038fce3so592253a12.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999449; x=1797604249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=PD09iWL4h2rlqGa5m3IfSMuy8nai9fAFO+zNONwGtuWrdrq5ehgF00vcqqjewbUZoF
         UK8uV7V3FQM3U5P0sy/NILePDphpeyQYHF6BFQhmhx2VJa9AhxX1cUwZdvnC7FgR16Vr
         ZA+IUT3fGhz/1m3AHbFDc6AYHGrQM/mMj+2fASJhqFm28AaU1LAfUAHHdC4yKoRo9N53
         z3YeRZdm/O9WG4vbECHBcpkC+1fL3WxSJYHR+jNNDcwNS1BBVWDNDHJQ8gqNWWCyMmSa
         8ZJKZ+sb2ZClaPFG7ojDvpKnI2J9Fp9wON90uFhE6Qxsw3LwgeOevz8iN1LcFHwnqBRJ
         rh2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999449; x=1797604249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=M39cYPgZPN/29VnzEfCR3xdkzJQgZUo9tILckyWE9h9BLxGV/0g9CWGX2iNqtc5eUR
         mjqC7Sd7WBpIrf8NXeqkS41tNL0YEPidH6oIilSTYFJnlWBGZAAWaK1BPTvn5nmi6lXt
         ynXhwEmHIuO+mwRz2L4WSDPbz5+Ta0B05GN8XV1yRcH28ZRD/uCx7g3Xz8LievQs0/b9
         0Q8Xgj/+9l7AyowC/VU+/z8W83q92nwiitTG4Hj8Ij2k5wpyTR6GP1g2FCy32twLR+FT
         q5ZJhOfhrgl8bfbfWcgP/L8JS4mQRqWfXLZfOuu4XtUxxFM7obU2fw+wyOkx3AJ/dRpz
         hkZQ==
X-Forwarded-Encrypted: i=1; AL+hErE280CmP2IiQFCxNKH9DMJpALESF4w2Fikjga74wX9boqgaDUgVuIAX57HU2ZeZRAsXiAXr/OXPd/sa@vger.kernel.org
X-Gm-Message-State: APuU4Z/9MlnC8FgFWqY3siq+Vyr7hKRjYK6LWmJ3w2Fe4ZJQKfcZj0qA
	hGILuZxDKkrJUPxx3EBpEw7ZzHm8TPS/vOtIiF1hba8wIw3ZXLOg1iLEdcwVotMk08P7cofwRP9
	bFk4hxXN3fsJcCxhen7Drd2dqgzZ0f8/YMEkciZtIIY0MySa22HFQpBq9YMuyBpTL
X-Gm-Gg: AZFdTZcTYKeqzYgq14c7QaVjEJJqF5MR1Uwy6wnK2ilfMct8RehkTqcRMCqF4y9R+fm
	ICJzv7vnsCH5bOND1KZSZYUwZMzdCRP82j+ASc/kRWSxoq4uiWCxdcrGAIjNjIARoNi3ucImcN6
	VpD6e0fX3/a70KlfrQXu9AwHM7xTo2jBySzOBYJP2S2taSDtpd222hjDgRxkTbk9GCEmMlQfpVK
	UwJOLDw2zC0M1/4+Y9g++SrtwXPaIXUK55u9BV95WUV+ZMMGgJx1dZi9H7RHpOUFOIr624fTTMZ
	NoHQPZLtEYbsKtgFPHOZdW7AzFmokj7hJQQfNst2QgEb2QNnS8XH9MaMNe0bML44GXpUeQdzvmE
	xhF6FIdVm/KyKFA3T+ADGfVy5Qfw53SZECtZPsbUOAuG0CYMvz1+X3v8v5my6mgo6xnBuFlC35D
	O1jKOVSa2b3k5AYL0UNJZCAlyzuXcXnvTsdRzSy0WgC2+R4ZzCZ55B7pHz
X-Received: by 2002:a05:6a20:6a04:b0:3fa:df2d:d3cf with SMTP id adf61e73a8af0-41f32788e02mr3093372637.14.1796999449030;
        Fri, 11 Dec 2026 06:30:49 -0800 (PST)
X-Received: by 2002:a05:6a20:6a04:b0:3fa:df2d:d3cf with SMTP id adf61e73a8af0-41f32788e02mr3093333637.14.1796999448534;
        Fri, 11 Dec 2026 06:30:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1999f5c65sm1371204a12.2.2026.12.11.06.30.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:30:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: mailbox: Add Seca IPCC compatible
Date: Fri, 11 Dec 2026 20:00:43 +0530
Message-ID: <20261211143043.1243144-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1a2010d7c4f4ae5d4629d2709157d7d47c20b3ea.1795517600.git.yadu.mg@oss.qualcomm.com>
References: <1a2010d7c4f4ae5d4629d2709157d7d47c20b3ea.1795517600.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: cbgX7dqA9OaofCQ0Xz9qRavvr-MqDR9D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX9zOBkndeAB9B
 NMXfSVdoYtwgk4glXulKezfEsVB2ouULn9nwQpPAEnKKtUgr6vll2Kg6NXNujJ5nehzxynroUIV
 MHhWL2rfSdG58bo6ZDy/7ggH6RDgmbGxtJ48iYBlOPms3i3imVyhDM15Z6DTdiD2nI8XoONxXDy
 Fwzn5IC2AetLcWpmM0U8vnV4TWTkToUBrSSOK4p7LDOkKM/xQQM0iX52IHvOh0feVEynpMY2x28
 SfakAOuC7eB01JMo2GAfUOH86RslrKW6xyhO6Kk33EbZ+AuFMkg60OUiwYBnWZ/oh3tio6VQHuu
 CjmBwQcoZDHNAUpnChW5Wplfj9XuCQ8gKbP50upzbKJUgB9GIZQdMY8dI5uzd+tTyocULhzCFxv
 wd5JY6FFfsSB7lMv6IZake8UUz7Gw88Cmgg+C494LxmHOSPObIl8Z6uCgk0mNKvF9EodY2oOkgf
 aSyTfituRo2xGpKEFlg==
X-Proofpoint-GUID: cbgX7dqA9OaofCQ0Xz9qRavvr-MqDR9D
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c0919 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nMnFlzKntiaO6Jat-1kA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXy7ifzjnt6L/r
 Z06/98+4jYpZbwE8lfdB0uGUjArRmVqlVAqhL1GrzrPmYtmaoLOtJAvogZudIFLzQT1oen5lVLC
 hYS9j/rjcYu0y0wnMvX+KX+YVQ5lrv0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Superseded by v2, please drop this one:
https://lore.kernel.org/r/cover.1796215830.git.yadu.mg@oss.qualcomm.com

Yadu
