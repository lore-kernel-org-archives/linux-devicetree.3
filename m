Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851737;
	b=0h30TWktrore1NkhaESGTvkrNPWVnWmmuA4IEN9+MZNC2sfX4EANV7DcWo/pSCXT/xt5
	 rhVhCD6RhIVkeNzy7wpVN/ZbYnnyMfOqpDViUEPZQDpwe05loRzsDkAGe7pw6En+onq2b
	 rn3MhaCYJzVfZv3ksQyVUOQBrchznIE5ccccVyOTtd1gwMz9hieGOUseZpf+bkGBDgE+J
	 pXv07MG8J3V1M6jThgH2eIcLEvzB57x9z0xjpSIQcxV2jYfOVUCn9KcTlQEWImV0YYupp
	 YW0OYOLAYXUMM/LBDtRO1gz7iU2ZKoInOCnz/9Txi2UoWGODt90wTGx9TwyUPVP5uCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=;
	b=xnXAOGbo0hHQF9GG018ZlbpjtupucEqolwp9vX/o3eN+/+HZ5oe519LS3M/5s5BgvmSt
	 0+2/haPTDvVQxnMOxr2598xVTaTW9NuMcWXl7L2anyAKBjCPXQnTEBYdW+ci7TqLNfD98
	 rb+e9wB6hliQNeJcACHIfg58Z3IRbNb769GvTmezK87jvMeT5KAPj1vdTBqBvhLevHaDW
	 pDAQzDnsOVsJ7enmeVRrVoCcPPh41+10deU9oQzNj2BRag6bSaeUsjc4yj5ywPyufYBF7
	 DegXcTddYtWShzjL0C8BnQgzozQytPi+durmcIkJnpzzPo5tKdxYywOrR4GLLKdBviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AYnL15nm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a++Hkod3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E459606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E459606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AYnL15nm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a++Hkod3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nbxE178579
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:15:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=; b=AYnL15nmTCq+KeNK
	4aIGqnwcf2heTm9FZ4Y9PV2oITHzSo3bWA/lRKUQxQyHQ01VehL96afWgbjXhzpe
	ouUwYfI09E8sAadJAclFKT7n25sjjb2EHLsKW5NzM7cL051ntUlvk7MFcAhKGARa
	AOShHCdUX+tMtgrv5XBYmivUSLpSFOZckOOFB/jY5aiYeR2geP4vuZIj9/o0dmCk
	nHiCEXn9SJxRcYPuPEWNw1PKtcXlhshGzwRuqSfonyYbLNwDqGj0m5sEbfzcKgwU
	fH3TsowHH3TGzYGBd33wyUSordxToBMdcgNzujEusI5HII249TxlBX8gejzyTq+i
	5hDTlQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0t41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:15:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b08c7a969so103561685a.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851735; x=1798456535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=;
        b=a++Hkod3eUX5bNlQ44zIz+mbL61ffXs0b9tupHug8oDL7m898CMDFOl14mfhBJdlwb
         In0r+Ck8SvcakcCH5E/HnR3BIGfVXPlWa1EOt/gGOjSePOjMBMezEdjDV5PfDM/ngOTy
         StnVBOtK4UYV8+9INZlSRBoyhdSqOUjqJwaPBEDMUA9isVLeoyElIpgCBLNgUqLGkuID
         fsuc/ftASIhdjjcPT1zO/SjIVgamg78a73oo9DmOhpua4Jb7gJnogy7w0coTdG1quw8e
         0ACfgfhVczqVeOod9lgwZ1X2DuZs3JfH95oKR4U/+5u3XRwSWcz2aNl1KmWNV/m1mAnU
         uejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851735; x=1798456535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=;
        b=UGD4OOD/fhnF/d5vfK/GAYOEIJQ6OwYezsEnjuHvVi1tx3lm5xPnO5xwA+htr1S+Ro
         zHZ5CnZfM/nUyGf7SWKhR8Agun/aXltrcc93rjevJLfP+bh51bNUyS/RJXIq/hVzSTKq
         AOGyEUrErcTLCuWtXjSE9xeubHAGHxSqV0+aZxgx3JymYqM3QIqqvIkHhiR9+B4G8eSc
         RQbT2zgOx0I6tS36bxpIBhRuHRvTBvGZGPPIx0xY1Dctv73iG2MaV9tWelU0vQsKT/zB
         i/0/jt5q1A8+2qJBMEqQdayBcfOG++gm21ng0ogrSuIvB40R7pLwOAdtikUEtGrUDsLu
         zj/w==
X-Forwarded-Encrypted: i=1; AL+hErEv3by3Aaa33dvBKwxfGADEVsF3RFvds/4ca6U/xg6tQFRpRZn+SRdyhFnX1Nd6O3kvlK79DZinnYMz@vger.kernel.org
X-Gm-Message-State: AB4q+uHSOAStaFYgSuYYlUCWe0Z8L0z67Lo/mPBbk08HSgZT/OgFIxFn
	WLY9iQsvM+e4BBO/PuYFUkHtWRdZ6uf++e7W1HGEGwZeHvHSKanrphXAjvjPkqu3H1kr4fifhhQ
	HKYxLk09WC/0tUKlOxrgihEUokBmtHAzD6XZ+RPic0BBVtHGRmuccjNm+MgcM7ocX
X-Gm-Gg: AZFdTZdLGypPaiy1QohMLDO+3dGkZuuovsno7S8gL2zabiXWQDMwF7YJxHeecX2h3em
	mzb3cT/V8sSXQVd2GhjGe5lLr1AFcqanopIG7mryWQT0zOIIcRFXln5Wkp1iJyTIGzQ5duDrXL8
	Rl6uIWs3Xe7MMfvLPax8x/FLGOP6LrgRqeXy8mOikfCfHf74XVrjmzvl7pyy3C7hm5dX6n7ojfW
	engOwYF/mRP96wyjgUufV/Rg+SWnP8wEhjstcRZp2PNzSUoIxFM5dwhvDpfA+4VVnQL/ZI/+BBw
	WnI0M01VLw/SyRv59qx3pA2ytkt+Xx22nS4fk6IKqfEcX05V54mkGHzvJYgq5N8RSdlTiaN2ZGw
	SyOzqx8lJd/AxrNqNBg9ikBYmW895Hab73XLCxHkQ9ALFdz07CYrtWQGWHRGyZQU3OQYU1nVqAz
	oolUjjKQ==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr127221681cf.0.1797851735310;
        Mon, 21 Dec 2026 03:15:35 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr127221121cf.0.1797851734710;
        Mon, 21 Dec 2026 03:15:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm164616066b.81.2026.12.21.03.15.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:15:33 -0800 (PST)
Message-ID: <59a1e74b-9bc1-4b85-8018-05044fce847c@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:31 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: lemans-gearvm: Drop duplicated
 reserved-memory nodes
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sashiko AI review <sashiko-bot@kernel.org>
References: <20261221082918.620548-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221082918.620548-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b290a57 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Bq7s6sOGaah1R2P-7FkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX9NXQF+Sn/igK
 GLl7E0IcI7kWp8WB1ehNJC+eoMb4573CJVf0TEkoDfr+cPzceINVJGHnzIWE9NuLpaRsCyfRZ1e
 NSj5Fe77rQ16Vb64zPVB/j6xnsX6BzUrY48ewRx0adsSYvMAakOuyJRIQhY0TekS46bCsNe5YZv
 M0QNMMovK9VTDaosXbS7OdabJvRbWPxTxq2pDvgdPuN0S7ellIiau1AFSDYHjyv6N59CVF0m2Me
 kgS5P72WUBa7Sso5j4TSwk6ivwJkfApDnrL8pjIZywQIB2SVpdg8XZq5Q4bCIa/pzyHiotDlYGM
 0JrYwZkG9GHEmkoNrpfjCyfWoQjhjhTEB/XEtc1G4UQl6cX4A5giOWUbukIpu2FYaaHhZMrHq5I
 bNWe8hMRJXKE3Ry15sElaiQxDcnqcgL0awbFPA/UVfznr8z43laiRovAsoiyf6J55A90jaP6jGu
 3FKsscXComm7hbzYI6A==
X-Proofpoint-ORIG-GUID: 8ALweRRxEMgcLnWPVNUv_MZ-JeuNYPBY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX/WbpqrGm/HHV
 6tV4rMYrA0yKKcjtDZQGfhISnhynvUkPUHpqFJqev5vKVKb5TjH8nzW0WQybrUoD7YaRGS8Ax2p
 BWWFO/MOfkeQnHI/2y2hHujGCvKvSWw=
X-Proofpoint-GUID: 8ALweRRxEMgcLnWPVNUv_MZ-JeuNYPBY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 9:29 AM, Shawn Guo wrote:
> lemans-gearvm.dtsi includes lemans.dtsi and extends &reserved_memory by
> label, but redefines nine child nodes with exactly the same definitions.
> Drop the duplications.
> 
> No change to the resulting DTB.
> 
> Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-191976@kernel.org
> Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Closes: https://lore.kernel.org/all/e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com
> Fixes: c1ef028799fc ("arm64: dts: qcom: Add device tree for Lemans GearVM variant")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
