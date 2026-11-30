Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029301;
	b=xCnfwdza59dxhWgfjtchoE1cmbr33WS/DeGbW801+x1wplA1gxyTPqyFK3qPqj/dvGuD
	 0+4fK0nRFVMjl9cOjkbem2R1jV3lrSzojtNl/aT+V3pPZyIcwwXvnOMrfLoZUn2MlDeNo
	 iXBbvmD5W8LnMhn9AMC0/5nGp+WlDzvtkVQyVaKl8y86OI2Tjk2NXtW+F/0wJA+mFN1pu
	 9JkEoXGmqTDXzKKoHdqnhFVFPH6X5yCegSq4nWpmX2TUNxLqj5O8W2K2mT/AmiXhqdNcv
	 faNUG2bo5ffwJU7zwmhkbKy/JQuMJXkKVRp47zdnAnlai9zaWyK7uSKDTDsYRxNDAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
	b=irBbM9ps9Xwt4NKqfZ8add2BetIDeczT3MdOSLbbSfcNGeiyFpL4RDHuslvU2Z00vTd+
	 m4c65dqDPO4tRsY1Zua9FFgrq+RywIUHNmDIamcoYRierehrp1oKMAJRutRvNY4+cJnb0
	 Kd9ons8VS3X5emLuj8T//Nqj+kmWflj3EUK/3U1ueFZgIQSMPqSPE71nSHNU6oduQIL64
	 2F2jUzdsqPx6kCggPYCdDwnriJSRPpNIHadtpJhIXmaK53u/BsO9lJwvayiTSv159unsQ
	 8a1K5ef+gQqtjlhT1xVoyCvONDR2S5mvA0o9bh9vS1QhtN6hjpLxnwmBuYV2FS9wvbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C606D606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C606D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GTYR1808617
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:01:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=; b=puxJ9W4n60+RmDp2
	RD97Ti/OZW0vFsizxgoPg4uSOqtH0fWiZJBa6fuT8mHocP0DExx37YLjA9K4BWU/
	u6moH+igRCWNJOhXanhv0S3X6ospNNBbzBqOAnb6vHP5oemsf/W9sMoktLxRHF47
	TV61Q92BLU8rHVGXfPNGOd2wn0cLt8LBzABkNWVhZkKxWDCG0zz/8JKPzjA+rXL9
	8vuyIrhB6VIGGBPiqdxcFKwkmoYzZIemMKXCsatrD3m9zQ2ahfy2A5ACbI426TiO
	DD8lLASyeEaQ32DWu6z2k/i8DXxIqZXrg1Mbmpctzt/Yt82WC3RtMm/KHgXFQsjy
	3N7tEA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5jbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:01:39 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2d1f86515so359601137.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029299; x=1796634099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=IqDOohlry1OFDf/ZqfdpPpShSQMzFaHiOzgyoe4pUR1aZAzRWna5jqzhfhrGbizN3R
         Sj+ySeDaaWVDkxsjljbymSA2Gb2ZaBqm/rR6ORX9aW/v9wT/C0NLmS5/jrIWQNmIRoW/
         /eEM53W0dlh5NR2/tp2npMM57RC351LK5lkfUT9txB8wCVc+SET/EHh/rzC6KapnqvVI
         CnGQdFM+F7Q0vCwh12+ZBXSDoZEG72gD2aJMwkYl1hFGNXlUgq3ZaABwK0rejEe7L3s+
         9KVSmPrfWikeQerXHdJlmsmjT2gAKuhbGH46FcAQEBx0dHHI71fHryrMWado1h98COAA
         MQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029299; x=1796634099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=Cn0S1QmV2UOukeLjDLv5nPQSuq4925db35TxawpBT7vK2E0tVoxFRHso3FUGF0n7yy
         SXmyt+9M0bXyiFXgTOobXsAKuxj0+q951HYoRc2h0GCjSBn38CdBinH1XwPHqT97blIX
         C9Yk/6mvvuuS12cb3Rpa0wtsBXloMIdd0VqvcS7XXs1UseMN30tlDiExEzrzGdJ9YNGq
         VkIr0MBn60fNy/LisaLzrK5zxOAZYXNK+v7q8qnDUyaXQTQvwcreb5MMRZss09x6BNeW
         8JfG5iWn/3DDUG1DI/304odHrQH7a6QXml/ZdFVAoL5KAa8uMgzWYyq5x9kMDhqELm9J
         UMwg==
X-Forwarded-Encrypted: i=1; AL+hErG1ydGj7WhHzy4XBfE+3ne530xLO+mxgwVerV1Lc9H86hmse3e3hK+RXAy4Fkwq5uT06In9e6dDZ4xU@vger.kernel.org
X-Gm-Message-State: APuU4Z9vnjUvu8HVTY5/mhLCOL37CYWrJ0UBuy9bYnaaxNUc80ukBw8J
	MLVUc56BvETya20zF2/D7VTVLXpp4GglKl0luGux/qaxx53cYbRSGOm84aqGZ7shrkRcTS0Imyr
	d2C5FXNRSj2IqwrnowvnhMzYet4LKdX3RSuYZzqjgt/hKmXmLmG3XUHw6Ec9Kr8DA
X-Gm-Gg: AZFdTZcDfo61sM10F0R2DuYOsW6Oz3aXy5EDBcrC/KVMetlucTPaFRB1aqSm0cyGmKw
	z9L9caBlslyDqCcV621v40QgURA8F2+edvFzoZn4obm42YHs21lDQECV3QxoiONH8OS5rxBf8HX
	pXAP0a9ecDpiucrNBdhGRkh96xxxK4RJ6RWV0nlJ1qKAjfcQy2A85BrGOubLGIaRo6/VdFZ2MF7
	KiwehaskJaKQGQ+9UBWMN1tIygeE6B6gLbqtSw/HZCiyw9nG1V40xHg6k6DnnsAvsfw3eICAm9+
	vOJav1+OsyWe1VnOLUROGaPRHg/ArIRQZNbSYGZySDTGDMzKVpIGMUbItahUni9NJgHFBcTT8Ul
	fDTjPaQy+rW/2mYCe4otSheageg0pM0pU8qJt906WVzTy5Q807uEMmiEf3wsfpyOm5Abaqdc=
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966139e0c.5.1796029298846;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966081e0c.5.1796029298366;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1120806866b.62.2026.11.30.01.01.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:01:37 -0800 (PST)
Message-ID: <60784dc0-fbd5-4f76-8b6d-d80fe5bd1a9f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:01:34 +0100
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
Subject: Re: [PATCH v3 0/3] msm8974/wcn36xx: recover Wi-Fi after a WCNSS crash
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Luca Weiss
 <luca@lucaweiss.eu>,
        Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, stable@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXwRDJdpqO9UER
 B6IYcyWTYotBczxMi5NrFTIi+jxXm7FpBCSQm4NHGAQNsrtIeNfoTCb3APikNEnMUuhKDOu/OcL
 GUyQFxYWhFgZU48cXQbitK9JLJQaC66S5pfTofI0FZMrnbMizwt4JmWjkTX7M9aEj6MhQI42Q2q
 XjnPwo99rFFYViZkVuFBquovupbN2Xpppgtt02Nk5JDd1QGpq53z3peyHVrwkPeNNB/JMyFrT+a
 ZuKEOHwUkKU8Z6k1QZgtYiuWlmrZEKKP7Dz7euLDCkrKcuhA6qGgfTpsO/Qe3+SFwCOTcrGxRRM
 hV0a/HcxUAAUlk+OwZLQjb0afOkwEP6L1omkYOtCRkLPjJRmdqXV0Z75I8M4SAhA6K5CwEtClv6
 DYLlOsnn/5QhLC5x1yKpA00BaWHyhs0z9WCNtqssVvTlpTH/pFm+4q1pJW5D1cexU9IuJn7v4YO
 Gw4EmMHwx64TiTBmZVg==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d3b73 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=ijiOvS2nfZC2uq_SahAA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXx4hlha3EjMue
 QYoV26uU+dtAEoyLGF9Ds/1f42uxrXdC+A2EbumHmq4nN7evZxscHeAbb+8dL0MyDsjAsPi3rso
 E0r9WOtjPBxEvhvpKLX1Fo0/xOlw1cc=
X-Proofpoint-GUID: BpLAn5sv-j32Eiu-vvynRKXx7EXkM72D
X-Proofpoint-ORIG-GUID: BpLAn5sv-j32Eiu-vvynRKXx7EXkM72D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:22 AM, Alexandre Rapaille via B4 Relay wrote:
> On msm8974 the wcn36xx re-probe after a WCNSS crash fails on an IRQ type
> mismatch (DT edge, driver level), so wlan0 stays gone until reboot; seen
> on deployed Fairphone 2 gateways.
> 
> Tested on a Fairphone 2 (6.12.113 plus this series): 10/10 forced WCNSS

6.12 is 2 years old by now, the driver might not have changed
much, but the kernel around it has. Please test against
linux-next/master

Konrad
