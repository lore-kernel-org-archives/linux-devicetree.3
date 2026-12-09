Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826402;
	b=jR4Y5gwM86vUo6JQ3HI2nuNweTXU+jTZymM3HC9nOrkmWao8Ek/CMWcQHlqXBiA8fUGR
	 Cy854vNpTRou1BBICfxylpddEckNrk/xYzqT4NqyoIz4AkPcTGn6Rcu+JAhle8JaR6r1V
	 EPxqGnYJaXoPj35Z6f/+iNiMXB5kTJE/x+59Dgy3SapCtqDQgU0QB2hcx+PfgUNO5yCj4
	 4gMa67AJbu7oqdFXusJqO/CygZrclykE50x8oXuZCq98XibBQkqKi9QhHmqux7DSmv4Cm
	 lnpIQUKEikNGlHw5K7lvcCVaQ9feNwLSwTKcruRQd9xEA2Klw5ydQ9IRNCetFXhpBLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
	b=DolIwn8Pjky71nGFanavLcul0BL2Ly9WIqh2Qf/KmnmMnYw3l/mfrPh9wRFoDPsoPh2Y
	 Cvath2HlT+Xn+04IYNlkrD5y6gHvVEc8nVtgBOyv1hry97hd2kWi9fugQazBnMpAp25vO
	 iNz5+tnWsu4q15bSEdYIx89092CrwYA91U4/8huR4bTk2tDopUJwDSz7oxQfADPMMyE6u
	 TrHKxNqN7mDAVqCbzysrU9obqDFV25xMlzfOVHBtSWsiiIVR/nn+fGCz+/Nuw/m3H1MtY
	 z98Mzbijw2FsMMAP2r2ap7+dcC92owJ+lwdQu5cvSaJPE3IvHTcHNubnYgukQ2tju6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0DuMebU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Usk375aT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29277606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29277606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0DuMebU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Usk375aT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRde3665738
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=; b=M0DuMebUvP+a6KNe
	mbppXpeYyC5KqR53lH2lJx9nPK0IvX6ZulUvaO7tZkZRmoOZXI++r1WJAaRDu2Ez
	3hrqzeBJkMTChEOEu6SknUisoy3fXvgsCaIjvdRPu604UOAZK3zvXpfEEO6Ugrhb
	Cscqmeu6M6NyyT54Tn/R/yjpBYKnVK4YAPD3MUJfpyO7tlZTpYJEYD/JlN38TJTM
	B8zt6N/u4Jp7ViHz7H2nXgN/6hkqZDTjzsaPUIq+a478qM73Bg4QnT5HziF5wcli
	nzyiqIMfgjJ+s2tyC6F1iqmJvoh3LuI3sgdlVidHhSsStpUbM5WeDPMs9yNh8I11
	aIqTFA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab1a7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:26:41 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0120adf7bso32309e0c.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826400; x=1797431200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
        b=Usk375aTZE5ITIPyvlHl7rUBc0eCG0f17wsVqE09HL0DYxpO1dyIrWGZ0jaWfk6G8h
         BnypKZ8AvMcYOmX1AI3OwWiGJ1bcWELOngn18pBA22+fQ1abI8cyuCZIb1/5QhIiawGg
         zf3jspbGN4tjPuKekRsxjYq90LKNs2K5bN95dsrIror6Xuvyp4qpUBg3bv2Mqjj+lV7P
         xBJQk5zwQq26Ywi4sVSMLFB9p7QLVYqTr1jkq7r6En5gOm5CwEJheT53fkPo6VmQvpNj
         8hjAzKYzVka5cHK7xhFW4HFmhv0g+3yETQ4xJCqV0kLWicGNIyMnMRAgwn3sHAO/Gdhf
         GLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826400; x=1797431200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
        b=OJsbxafryeDH4n6qn34I33MhO1HxYySx8gw9uRz/PWfhL0OfMoCZKMuGbnbKhIVlzK
         ZLIjyc+TZuRzVdIIciQ5vhlD6JWnXnQ3hc+j+tvVPrS+oBqmdi/L9b40xCtRbgdh+pss
         V97tAc5RR6XxEKYghotyKjnZR9eSFaCe3nZx6KR6DnJ9WVvq+Lihs5HLTnDVF1IdzpY3
         2Wh9HH4Of4y5WoCfPpfoOZmRhGzFIEGXTPqNCluJ3jV83/yELU5pdf0GT+8i9RZSI4N3
         8T5g238rFNhKwfWh/6jYgHBQ00xf3RHELnHd54MQoZ1GJGlnVoRZIsJorVNPo0+aqdal
         yvQw==
X-Forwarded-Encrypted: i=1; AL+hErEsJp5OslW6VnzKcQIrt1M9uv8GIIbGOLCKjYoVAkxIJhPFqz1HIFpxe8bJx9u/MnAm7YwzDKUtT5k1@vger.kernel.org
X-Gm-Message-State: AB4q+uGK8eZWrBYgdx8wzAzD5RnjWH4ZJ2U6kNcALQLOx40530OUtlvc
	CuQKtYXuQ8vl51d4j7vJxpRg8KzMjtnIfBRzjuW21U+nX7lUpKAaK2r8rc1LRThEeUgr7+V1tT9
	R7OXK6AyncxF6eudqh2TuHXDAj08MDnAmA9KvLEH4J6BKICIL6MFxol54mKhzmP0f
X-Gm-Gg: AZFdTZdfdYlrKqBYfcMrP2f1XtsT/+FRm/PT31umW+q1vvJHCfCx1aDHqPvTt3uMdmn
	zezJxM1nR/YWrgcwNxnrW87ScfBcSdfOYTQadqX6FKJNhJou7BTpXTOSRsuQJXWwEZ1V6Oh2TXU
	49pyhbzPllUueYGgs8leWbcA1LKsMtsDMCVtJuTaRuARmCmyW+hbKrrgCzIB3M2pzTt9noGYq5Y
	yRrsaOuY02xBnmCToHAQPunHNuIgY0wAA2TtZDLnRialZchEYJkLoeevOfl2lqCRikILwufhZzI
	4+Ph8BJFT/0nBin4KXrA3WjTBVhGiWM7hdZNZpdcH79bsw6n4V04Pb3ukmImIJ/SzWa3SkALecc
	TCtH31IKN9b+oHNCxGAlq40ey9RdHIygmg3EiZ47qbMjFQuYgsE3RpVhF6AquN+UaLGM0/Q==
X-Received: by 2002:a05:6122:8102:b0:5f0:4838:5646 with SMTP id 71dfb90a1353d-5f056536cc9mr615507e0c.0.1796826400424;
        Wed, 09 Dec 2026 06:26:40 -0800 (PST)
X-Received: by 2002:a05:6122:8102:b0:5f0:4838:5646 with SMTP id 71dfb90a1353d-5f056536cc9mr615463e0c.0.1796826399974;
        Wed, 09 Dec 2026 06:26:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm84656166b.52.2026.12.09.06.26.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:26:39 -0800 (PST)
Message-ID: <266a9793-305b-463d-ab0e-85b3e2386b0d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:26:34 +0100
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
Subject: Re: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: Alex Elder <elder@riscstar.com>, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, p.zabel@pengutronix.de, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, arnd@arndb.de,
        gregkh@linuxfoundation.org
Cc: daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
        lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
        alexandre.torgue@foss.st.com, marex@nabladev.com,
        changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-5-elder@riscstar.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209141839.1235590-5-elder@riscstar.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196521 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ee_2aqc6AAAA:8 a=QLL7eEPBABKIuKF2U1oA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-ORIG-GUID: -aOAqO3PRNW6l3Yj1AE3MIhKNPZYZjgi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX/JyUQCgBlUAa
 hAJ89fkonkqSbERRSJZtLG32k/Qr12j8Lh0ROmg0xsplPsjfYAy3GFyePV+J5ISYnbeGC5Hb1wk
 mQmQ1bJKwn1LLdf6Xl05YS1Oc/v/+64Z64p0C4hnukS8gdFcCtYDVzjJQnuXJHtoiRJCP+h4H7G
 umty3ZiXJ1cabJSyRAIFgn1anHEQemotjdS9xGFeGLtVXfGn+N/K/w6XAIsybzJQUSoSMDwvnwi
 +sloDFhhK9OcIgIyLteQNfNP5ipllHYpe97BIgleoI4baudnqwcfD1i1W58DEf7JmMk/B+9ZhjD
 lLN2vMpk1mmK4yKs2o6iuQO3/7q24R6/2ICoXDHpQmv9OH6j8lCSjmyZtKGYw+wmA/HO3342DBY
 HaO+HqlgrjDrgdH5VBE5LnqFhKb7DtbQ97zUg8cH8pafn1TjGfi1EW671i79apJZxokFhNoQ46k
 NDQWIIXvfCpQ18KslFw==
X-Proofpoint-GUID: -aOAqO3PRNW6l3Yj1AE3MIhKNPZYZjgi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX/mVl2iTHdxkg
 slTazvkM+8SkEMe4AD10tx+e3F9yaAMXK9V8Zqg1D82KIopa2TqPX6yKZ5NPmHkNLKctZ058yW8
 Ee2Ym5y3PbbmxJ0CM89+shQ5ISaxMBw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

On 12/9/26 3:18 PM, Alex Elder wrote:
> Add a node for the clock and reset controller found within the
> Toshiba TC9564 SoC.  Also add a node representing the fixed
> rate 25 MHz crystal that supplies the chip.
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
