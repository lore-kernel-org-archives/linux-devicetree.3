Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413543;
	b=AfK5Ya9NIZZcq1V5JSHKw2uv0RjfWvoDcCDbGdwgpcj96+4ADa4q4w1tr6qA373ohcpi
	 J0MerMErVwYB10VWNR6XuGfCvVZjYxj8rbs+hczw5ApvTLMmN7o57jEnf8Nl1rcw0q9Fk
	 Ikyf9O3h0/AH3zd7geGDBufI8RYQqhsgP70M40+W8eF9r3Dt1RCZbUz4HuvtGUqryH7O0
	 wCm8DY1Nn+EuB9zlSrc1/V8DCsXDyDi1Kz0EM+rbXnue4lJ/nLCMphDrMirmo49abcdhK
	 8IC5+8sG1/zMo12riG0Mf2MIrX++jCsAsgRNYBrRmeJO0whfsRSpoP/YFgsZT03REuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413543;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=;
	b=SaOKbsh2x+LuAQAC64SKhLSVLs07c7W5HQiwE0fML6oSZEclgtPvtNSpdL7GV4RT4bo/
	 2LRLDXtyqggemeC3+Y2xdtJihn7t5HQF1jTI3Gr2wrHk14Z2/jfdobN/LeEc1LdCDvic9
	 gaM3ahD0ey1owKIkygPdL3bO9VpyU8/2ufWKRSs9yGprdcN2HD9IWwOVf5uows7+uNf2v
	 J1G7picBGmNipJqh6yS2JfePPTbPq5ODQBTmjik+kauXSssgEUlEMMpJAHr9pVrzrnxnI
	 cQg9aoOio9OrBXzx9zMsxnyv7It8ohDoh8YrBaoZikNeDN5lbxShN0tCxDWB2PM5GUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IcjAYNIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jVVrUZj/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD0E606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD0E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IcjAYNIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVVrUZj/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BCtQ1558816
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:32:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=; b=IcjAYNIeaK+tt4Vf
	1giZuOaVcMloikH0YgAFQBrQQ6D9MniNMV3sWgjcYUaGaZ6pbrg8/i+ioSZnZIRe
	8xdB1QiKqg6v2EGZZj20n1b7AoMwXN36drv7KrHbf08ZuII2wcWNAEXCx7UiEcGy
	nXA41a/o87iARnEJr2f77aqeg5B/YaJSyaE9AluNLDQAT9TafJRtndj5+DOMfQRB
	3+TArmwX2wHpleZjG0I2fkX/EL69AZBGB3aRSHh93yi6W74KQDmVOf5fzy1CId+9
	IdyXudiY7CJiNbX+7IBUlpOHlt/PgtvVxnjr0Tx133d88LA/Qqrk7NKZCyTHZAmR
	cQTHtQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhnkp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:32:20 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b08c7a969so43222785a.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413539; x=1798018339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=;
        b=jVVrUZj/sOSpTKllfsHNoifB81xQFGVh70Kjm0SVJXRfgQnHXcVWezeMJJoBttbwxw
         bBQSh7gEMKo8N8lmd2JcyoPzfQXVtCEHZmEBzfA+zcSrks6T0g+WkrCEVS0+99LfvWiy
         3qBblvXxfEjUBMxRHD5T1iN8Wc88CrCFsQrMCIjlYo1G2tO2F1KxgrkbZ1q8C6jhsAnF
         XpiXkwv/b6kDxvACqGzfBXvHuZYtH/iazDwvF5i5UnApQ+cxlqvWBpckeGJv1giAyGT/
         9NDwRwqCOs1xC1zMASes8pjx6+n7H+COIsrHeVCbqeZ0llfcNxwMnZrnHCaEPNUgi+ua
         bIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413539; x=1798018339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=;
        b=oKXRbE5aCTRylqd48NhwpVeUw5JUS/7cz1J8zIOX0NA2ANPdIRPvJmBGZp58QIcRm0
         LdvwiqlQW5gqv3X9j4ipTuaXICGPw17ZYakwvHmyvulqRmTATBLkW/0dbkLhNdHx/oXn
         GP9Cbhj1ETH7pQpyeJ+rZP4ths4ApiHNHBrEb3fUATXfX1Uuzhkom/mjUFL0Nyp80d8W
         pISy4xJPrLJfANBSgeo8Zf6vNWqs+fqobZgYF1s/GzL1G2dnBI9QM+nZyCucy8KCWTdU
         86nxaMZt2EwpJa7OlwNwxapi7wNZwA28s7JsxBaqUNPqKJIvdQ/Q1tpGI1BjT7zfTpV1
         MGew==
X-Forwarded-Encrypted: i=1; AL+hErGmttyj7DdMJnvmrsLmVg9gViV8sRnoAzfu6CG7T0VyMrSL4t0mWm7G3c/GdV6r7EJVN18t7NwzHHFt@vger.kernel.org
X-Gm-Message-State: AB4q+uHGcoIXQOj+qqDXhj7V7MhiCFiL9Ehmk9/DGPrmYe/etYNkaNDM
	OBdpXbLtSmcbAwUyGjOtmSnT4s/Jav8+qGvaktJ9PTWqyy3hgbw0CCaGuRYfO4SsnQ4UdlAbXTP
	v7mySnaKpGeYnCTubgBIL+f4jD1nWPMrWAWvtUo7HSR6Aa3CImzwxjXxNtqgZADF1
X-Gm-Gg: AZFdTZeQYHVNmmmql76x+07HKZO3rZjpPNNN22/pz7cQpOFA2bJcGpvUnsHvKk+bPcP
	KyhU9di+k6mLIvUQQKc/Bcz+m0mNfuSwEJyvcuLhamqHPV0skuYqzYmE1tAPE94iDTaenmO7JYe
	oKmOgiaxVe/Bq36sauUWof46v4mBq1o3iYk4LQAx/aw4RXaA9OvaN/f0u31nBKLQJoMa+caxAtp
	JLCKn+2I3ISlKa6Wb5QNMle2GESs8lwIuzpCfzOKyyuqJNUlZ5wZDo63ttXCyit70gk9F0ZCtCS
	F9oJFq9oPH/Zxw7av5kNtblG+5YkOde/6UMlxDcGvubbr9KAXHLtRf2sDjv2lgoLS2Rbd9vay3l
	S+fxnw5pJ5mVdy0l6OLNswAqid7K4S5OUjFrZgz8YBVKB+MNK7ylHoajC0Ih6jcEsdJk05LTIsj
	QCYqgJ2Q==
X-Received: by 2002:a05:620a:4041:b0:94e:2680:b669 with SMTP id af79cd13be357-94e2680b7fbmr13192085a.3.1797413538788;
        Wed, 16 Dec 2026 01:32:18 -0800 (PST)
X-Received: by 2002:a05:620a:4041:b0:94e:2680:b669 with SMTP id af79cd13be357-94e2680b7fbmr13186685a.3.1797413538304;
        Wed, 16 Dec 2026 01:32:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm898614a12.10.2026.12.16.01.32.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:32:17 -0800 (PST)
Message-ID: <d19f0e7b-90b9-49af-a0e7-cca82fdaf454@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:32:15 +0100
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
Subject: Re: [PATCH v3 08/18] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-8-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-8-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 554nJb-UGti9TkIvm6YCdMX3-RVemDi9
X-Proofpoint-ORIG-GUID: 554nJb-UGti9TkIvm6YCdMX3-RVemDi9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX1pg78xNHGjC6
 dgF0wHfZSdw44w/wn4250OtU0jIR2UIP8nx7XO/sgAkB5kGmZssOe/ZyCO5BASysT28Cyb07XPo
 vtv3rCznaETEOWoPsVGjX3szcw+OmHs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX22xjfJ4tgR5P
 Te+A55D1SRygmjMBjhD1NmvUtgUWyxwS3PgtOPwFrzwqpPKQ1Ld75VGNTE9qyz5tU5S+4YH6XaH
 wKvT9pmIUO2jmUY1wkzHD2olBiQ/S6j7UgcvieQfbUnbBzknhejnMacuPeOR+wt6b//eU3jajv6
 Dyku3qAUxaleB8ymKpu96p/oZHk1CCJ4qVzVN1ECkiDkEK9+AFERrQd28B7n2FwxVbFoxqiCTKY
 qXHgjXFGYDn3HeHVujeOy1qYnDrZ3wyxitsRJgHFUikKT2rLiwYjp/GdqUofoJBofrmT4IUcHFB
 IY0rbix5C8lPJv6uFlGQTSSnFDCeonvS2TfcHPRphAKKdSgYNYMaJ+McTD7HG5yEcmk6p/ENXfO
 vLNuDUgD/Nufv7vTR/YxcvVeVpeRr2VoudkcCUi9oY165dt71huxhddEVZHcyU6iDA+x69wePH3
 bTvu62L4EBMqOptDsRQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b225aa4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=_BKhPYrBdyKleTogyrAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
> GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
> drops the override enable that was set just before it, and since the
> switch to FIELD_PREP() the equalization value is also programmed one
> bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
> override disabled.
> 
> TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
> for a field at [13:7]. It is harmless as the amplitude at [6:0] is
> written afterwards, but fix it along with the RX_EQ one and use
> FIELD_PREP() for both.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
