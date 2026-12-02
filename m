Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207336;
	b=bS+GbM5MgkmML+IC0oyVFC8tDrFhjkX1+XV85Z2uuDIVU9pcaaj6wyhVLLKPJns2l2XM
	 Cd1XRC4vtst5dq2OhEN+mcYfbpy4OknpWJbIc7iO2o1lbTXOa6RsU/10eZ3b5+iPGtqXH
	 tZJqSNpyRa9nnmtMM3wonHR4U0YZ8aMCKNEBmda7IDbhBAjCV/gE9sokDFtS213YmAq8a
	 Q744lP9D/GphOttg8PuPoZPFc2XTl5C7zdRIMIEBAi0LzrwXTvSsQFaJWXHSYEGP6gi+l
	 sZXHMJE5BRb+TOOj4IcJA6yLzP8BO58yllq4GcU04NhvRimWgJxf4PZyxYLpvvvrUzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SclgQhYEFAdgkjPl8mU+aO2BlDOL23wmLoYVwIB2IjA=;
	b=sc2wgCMa1fSLRUlVUfOaZuqy8K1HyFkB4aq3LTGF880M7WBb+nhARzRsPwwNqgMWK2Hx
	 gaso3UXOmUJLnqI2D4sIu2Db9+pohETbYMlJr/+JA0XAYQyjXZZ3amkZkP8kqETTnKgW5
	 AstpIWCH4h8q5EIz/To/TXqIXuDdrFR8O2FGZCj22NNxmeadSLIACvSJH6+2jhP8HQ22B
	 lTNLinxHgs5Z4EX4DYp5/gNFKO0NufmgCvwEfv2rV/rWeCmRDqF6kC7d3nA0euQ/ZNxgH
	 47CRloPipusdJ3IscXR7jRDRhHHoeu9aKcOWNZtRgWBLA+3VTtFu6yjs4uUqnO+zpUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kh2CHJ4Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OSq1gyQo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8D9606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8D9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kh2CHJ4Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OSq1gyQo
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRar4111179
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:28:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SclgQhYEFAdgkjPl8mU+aO2BlDOL23wmLoYVwIB2IjA=; b=Kh2CHJ4YNZkdMyS0
	yupEEKz3aQcP1PTe9scNC9ljFxAoaXls9yKt8ay+W7cFkO4q+ska9d5gV6JyrGbK
	LwYISOPjIa1Yy034s9pjwNWhYeEZ1iS8SH528wp2TjRF9i+CKYYJg9O+k9TdTKuG
	Iykbm47HsZvEdjY0IuH03mAJTe2/dOZfZKhpqLqE2SS7lCDmxYizeIMMHG133uHt
	XbyHiyb9BlJDpF4gDa95KOO/7Xs2whHfwkyAqY5jOHm3wkrfI8O5uZtbNJ/E8HIC
	QkvxMAY84DGFGg8ztEG9ACMfIOeLTy0hGbLBk7cW4pDnuvRX0Y5a82XlVoR6XCrK
	mEg88Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vku58-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:28:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so18811781cf.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207333; x=1796812133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SclgQhYEFAdgkjPl8mU+aO2BlDOL23wmLoYVwIB2IjA=;
        b=OSq1gyQo6DogwQg1fXOl1kYjphdUa7ReVAdJM1oIMDnkVzdI4xT6jTnxWN3fDK2N35
         476O/00ijwz+DRJ09q7Xq1fEivVdHmaJFC/HgMZcGmPkqxhapQ2cU9MoaaisC5l7fp6V
         TAs4JXaeyqcU80A1F6CN/EmQeiF7PtT+WwWjwISMyorTR09pwpSQbaFZHbbNVN8yPmyt
         PGvNLBMQ92Fh5h7sHkHuOUCC8pX7ZD9mh+qzrI5GhOOAs/2ZmRsNkeEr1MgtqNH+57aA
         xCzxP7uaaV12SYtpVd9GfaAsBT8Mji2uwVCWNwykTJgKU58JgRaj5fi19yCmfZYeWXNv
         hbCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207333; x=1796812133;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SclgQhYEFAdgkjPl8mU+aO2BlDOL23wmLoYVwIB2IjA=;
        b=JEvAWPtMTNBS62ZM/oR7Sn8PFoxEaL5zoTcbtUgwgqHm+TJ3LsK0lY7ZF0SbsECC2z
         mwWp1tAQ3mCe5nAycsOPOfO/7Qzz4cWdOCRcL6MatTQ5064kdNsGfM5GPS9tnsIC2CgN
         AZh4LJPOi+Pd5wJT5BIQrJKdzjVZSo3R4RmAnr0MV20G/nd6eVxGGpaqJvW/+DhRnec6
         jYSV7Q4b5+MPoOKASht7N+gEcommVw/zdZv/pZ0GjoENcNsBifCJnEm+XUsFO5YPbPr4
         5zSPg3l62jW5rjPASpnNCAR1oHrthFXYLuPBNUIOSwu5fe55KzKXvZ5GuOaLfdXUx5S0
         enKA==
X-Forwarded-Encrypted: i=1; AL+hErGyJFYTOsW58ZdQqAZ2Obzcip7xGRY0stuAKBSLzgug4hE2ZXIOAGbn245IPHEe3+t+SbstOoNvKkCv@vger.kernel.org
X-Gm-Message-State: APuU4Z/xk4OQCp0Gy89hDkdkRuHAVcjwTQ857hLBkzQmaVfFmBqctwqC
	2/aqYo3mTF1k1YONADdDTp+tu18CtPgFsF51ca10tFUcyjrKuVl3u7yJ5oHrG1kyIcv7yxMJDLe
	bTz3vjx5hpM9IrYQoS6tgGhkHANXmE6+to45ZD6ZM5uE4cMsgsPtgsJYA5lOCGM62+MqL+P5r
X-Gm-Gg: AZFdTZeOo0WabDmRBm3lSPYlfcc7b4HbOOf2w0usM0SSBJbqcRG3+waCb7FzUy1QSW5
	FLf42zYqfzuSbOsaONEHjYw9AnqwYA9rsn8rUEddysPVVwAXyXcd1YMXhxss9PPg/NzWYgR9S4k
	MpmY+bdEsIUSt8rxhKNk9LdlKTVNx4UAy0RKtOhgQ8EoP5XiVb1rO4jnd9nvcQ0uGXih1dJ72oF
	kzDSJjQhH0horLd2Qg66I7ZjDcMN9aEzqBDD28vOOMUBQApA4TGR+T6+8srQOXLBKeByB9hYQ79
	UOrHPDLSAVk7J1ZCSSjgAKGYpla9mXyxwh3AQuN5lTW1IJgJfZUtQr1DPn3I2hEPsiUqp6nzk2X
	ZiHwFPWLhq5M5l5jTdIZ0ofKu602mqyT6g846DJQZ7ZEADB8IshfJqZRRW96GozETqefDtA==
X-Received: by 2002:a05:622a:7e4b:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55d76a32b2bmr833824131cf.4.1796207333147;
        Wed, 02 Dec 2026 02:28:53 -0800 (PST)
X-Received: by 2002:a05:622a:7e4b:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55d76a32b2bmr833823801cf.4.1796207332685;
        Wed, 02 Dec 2026 02:28:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1308369966b.43.2026.12.02.02.28.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:28:51 -0800 (PST)
Message-ID: <cc473e12-4f30-4e21-bcc4-60b45091da83@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:28:49 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN
 support
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
 <20261201-wlan-bt-v3-1-c09de113daa1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-wlan-bt-v3-1-c09de113daa1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX8ddKm989HYgG
 6X1glIHzQUEXzbyEnKLrZiAZjOunoI7ultQB5J/oUrmKEufZHDl+/mT73va69Wj6QR2go3ibPra
 6AQECkdqNg9OfgqewsEW+Gb1h89eNGr3s9yPPOXg4ZwW5qwkvnCaZqkrz8KwKdIRk0J1Shlr4+T
 idjLnAzG47fcq5QbnDDW+KrM/5dfmqEGqT6Zgc16JkAcbAQJJiNEjtGhD3MPihNIhHHmBwflDl2
 gFoHd3imcQvK15Q1PVb5IlEwJ2Em3EqKqGO+PkhiVD7//jH7t1879QBQKsxdmwNUCa35pa425g7
 7iQplUuTsmuT5V1v4OkBU4WqcmVEeGkx252+io6yTwT3uMVuqZjItCxa95eC2DwljorFDjJk5PN
 U4KxIfZ2+afmBDy+Rp5YWNjMJYgmi2S+MuIkcaRgjDY4nWlcjpOrqY+BEZV9KYmjXWG8zhEA8zV
 3eDQNL7/twLSMuCg8yg==
X-Proofpoint-ORIG-GUID: qbqeQxHA7eMFcIzu7jt6tr6KaY9c1D3d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX8XbYFtNw6X+1
 EnP6Fcm7z+xYdmD+TCEA9+ZxNh39VLNQshsG75uf8LtH+H0zoDQqv1gF6ATb1/dqv9VILStcYWX
 XWHL23n8p7Z5Vxfg0+rf1JicfE+VrMI=
X-Proofpoint-GUID: qbqeQxHA7eMFcIzu7jt6tr6KaY9c1D3d
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0ff2e7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=JxF234pLuUvkpsfm4UYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

On 12/1/26 7:04 AM, Yijie Yang wrote:
> Enable WCN785x Wi-Fi on Maili MTP board.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
