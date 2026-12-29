Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541331;
	b=LqQvQrUKAXRk9u6p8448GU5znJuzo9YQUQpWgw0hdyeaPE6BQEklvc0qlB02xIFUALF+
	 qGVsSoRfiAX1FK2VPuUsEww04us3OFFwS9r8upfKSFk3BdRTnBPih+zS5WMCk8vM9+7TR
	 7qFIjoIcbkhoI9VcLzcUuj/O8Ye3dvzALH9yKGIBqyhSiZpQbxWmMnXeTmGdyRgts9364
	 qV0nuLauhFdaLwcdKwOSnqfvJisuJYi892oNbz+W02qqJlyOqu/ngpkYGmqxrmB9N+uha
	 U+Ujz1odV+TPltOIV/GnQnEjdFEuVNQhP4gyPXtsC72NUbyL9zm9yB9SzEJGmWrRl2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
	b=prZGvZ5L4O9Ij2KpmtaegYOS8HH1/NmPu3QT3Eu6yLYCbpubBKNKuCNQ1yQZkXUL0M/m
	 i67RmEPY57W2L4VTQ4W24z/JCSMA3QoQyH2DUPFBJpCo3925D8+E9NDgS6g4b08vmrpu4
	 psigKrkJ8bS0AJsI0Pl+Ma5sVTexL9oV8/XTlj28wsf2+WfQoV50t32FhRhH2D6eHeQJx
	 rNIVy3f/4UKIZGQanc8ng9mgrE7RWNKABKsQuunRgweZuGE8qKU0ZGOZoR+ci81ttXzxM
	 Kan2k66owcuTBNxizW6thdJOb3mIEt7wBV2pse3MzOaOC0hmK34L93Ez/kyTZ55UwhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cH2eELc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKtchdab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6D1606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6D1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cH2eELc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKtchdab
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kQmN451012
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:48:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=; b=cH2eELc6AZ6BZUf+
	+61aEuGTIAJYQBcVYRQ6Rm04bwCz8oNjPszYyH9F3vkbUx+TtwaaphSSUldqbpp1
	aWUILuN7Vy8FzBV0G8+0AIHfszzP1J+UhpPMXOFjXggGp9FBN/ohURqZGa+B3wB2
	Ci/+v9sgClazpyTVwIPzt/yKICKa0J9k0iohIXw6q/TMZh0CPCUwouO/FkDm/l6h
	Dvr1yyrpmC9lzFYepfTNdZdaVHrEoa2mhdf0/IwuN/6eM3o+6SJtOx1QANFmb/E8
	Q75cSRaZzKjBwQ6Foy6aiOPXT11+OMITe78w5C0mLKL0wk/OI/MQD745L0upKhAW
	LZ/XBQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58jegh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:48:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95306fbeb58so603019985a.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 02:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798541329; x=1799146129; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
        b=IKtchdab33Rhq4HvDzMwelUghbvJliKgTQXp+Vk7LXknTmhQIi8x6lh8jj5pSRpEZr
         P5wQiWY9RaWOlVBgXrpwA7sDWbdatbohRDz0aXia5GX9NLTTOnQvYDXBS0aGzG9w6Mr0
         LNmEzyMYKFTqRd1BB7bvuS9V2nv/GgDryS0u1a+WKOpCAPA+6yeeL1bNGlg30QsfLdw5
         rZ+l/HaucrntgljL57uXeHrBO5PZRVPRxZnBg+mrQ71i3BWToqttnX+GeuTwGOav5WYK
         CYem9nu/PQIayuM5akP0UWCo8CQrL8wvlSy0Ckv5rHIr0YJS1BGrWBb3ZHnP/VdqjThe
         MtAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541329; x=1799146129;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
        b=Cjr4NI/LA+emYM+dvMqx7Ga23XA7EMhRt4AJm1c41/2wShjpAbZ6Qz9GnSbdqUMoxo
         Z2JcwcLhrOUuttQ6pxQbcQtWRwOO0yZKmyWzwIn0FS0Lx23UkJEdb5Fif9jle7hTSN3s
         aVv54cf9HRD1k2/H8TzcK/GANLTB/DurrLBgr7cenUwlGbpLamuBGjCk2IqJNai12xUP
         FF1wROOXLCNsCFhBRC1FTHLIaGu1yFq//ptgklVviDXvIWomldVESiGhxxO4MYsNCvU6
         346AaUdUkixxGeUFR4mnJ5vL7tkpJatoNq9aoGcbSi7vlAhJKkLujHCpnygVykKiP1zm
         D40g==
X-Forwarded-Encrypted: i=1; AL+hErGQ02R2IxQ1ZQWyoZuVOb5QPCl6C6T1hBZhJoZXvTGoyBZrOkaWEjyqZn2/ycjRidFTNWyvCSb9GqKS@vger.kernel.org
X-Gm-Message-State: AB4q+uHwwcqRficnqTWa+2NevWAOrA+RqUg1tuzg2w4QPpAG0HkZVtlp
	YV5wMevvEbpUfjFC6N4AIAe2GUwiOdgPTdiEkD6H5p0DNLg2FVALL7+4O31P4R4XEwfuNm/COFM
	vFvP4kAQkwyJZPFmO8lOyXBIyW2xc5T5Qj2rBCnktx93yX8HEQ1RRDlKQk/LPI0TQ
X-Gm-Gg: AZFdTZdJhSHTen6KYsQEpA909iP6ELFjI3QFtgVbRGnXYvha+clK+e966JlW1hTYLq9
	x1qHjvLwUt6XEnE6+MHEMEdr/Jy2+mcCPyRvHQyXP6oQ/MymkIkxzn6O0aew1mfqcdBCseYekr5
	1KaykbnCfF8gXcpiOqdpvK0zHZAGt8VJSIjovjz0MBwmG7hVYn6G5Fupd5s/F48bqza5KRaOOxd
	WAQGJTxO91KdyJVG5o+zKLMea75L22+PedC2b+lk9IJFVfC6XrJfXRl81v7vwTq53mllTdQnMsZ
	T1X+DAd6QxdAbJRSI1RyYAXMyF1BgRkqNf/TU4RbTy/rnO0Joc+TzisBdmEyk+tNsgjv960pYcL
	DWA2feFqAOGGX3qzE/S2wXCk/H57/c5TAs0oCEsPdbp2bb/JFGOfWuImxGFTZYC8paqEZmBIhbJ
	Vj1v9ipwYI7d546nbV4hniriaOySVP3lKT5o48LRNxSo0xWdm5XwxGI6RnEpUHw3z9CGZQN8NCa
	PqncrM=
X-Received: by 2002:a05:620a:4542:b0:94c:ed16:1008 with SMTP id af79cd13be357-9562c0042eemr4110146085a.79.1798541328965;
        Tue, 29 Dec 2026 02:48:48 -0800 (PST)
X-Received: by 2002:a05:620a:4542:b0:94c:ed16:1008 with SMTP id af79cd13be357-9562c0042eemr4110143685a.79.1798541328532;
        Tue, 29 Dec 2026 02:48:48 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm67383638f8f.40.2026.12.29.02.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:48:47 -0800 (PST)
Date: Tue, 29 Dec 2026 11:48:44 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <azOQDCIs3PovUFo4@tern>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
 <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
X-Proofpoint-GUID: nyzZEwlXnpaxPIERHWdeEQzO55jYAifZ
X-Proofpoint-ORIG-GUID: nyzZEwlXnpaxPIERHWdeEQzO55jYAifZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfX8mYP765ddyT/
 zGNHVqcYe9blWBEi6jjCZjC33eeTl1yZPQUFH9c3lWTJXFo6BLy1GWxX+HkUr8UZBBN46kBzg4n
 Aj46FNo7TcX0G8kmZms9gxZQ1RbgAkrOA4kmZUDGUItr5VcgjmcoSpXSiX+gfu0/ZmoVRc7+raP
 BcWOUNA/VIdbxOhPA+UoYGRxtPmTs7ugsC9qLr2k8BBjkNfbWouOfgHnEofCZrO2CfeL6xi97RV
 2Ac/GD7sm4/zO6rP2WdejR7t+G+3EyWr3zJ3W4+OYB/L6C88kmerP7XdnKJk1+wyqPCzzebAq70
 +cNqknKUuwVREbOcAUlOZvDk/F8XE24vXTgN1psajg476ctQzp7XhKPAnqa4lncpirMfPWGFF1F
 Imj0tInsTEoqEoqQHRtl+GTCgUG9xg8Ei9qap7Ccc+xy3CLJD0uB83V/4Wr7Cza6aaF2KbqL0va
 bEJaLR/PhqzcjhGmKxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfX8Eu6oqmB8OiK
 2haXGxXXKlxRaK2AErKArNxZPLbUwn7Sw87So1iiqRPH6nT9YqdNNpqQOhP1wCYn7IvH87JelC5
 2PnW2OLr/N9KX6gLkc3MXmmd03A7pTY=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b339011 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=U3KGN89A6gPYHXKV3VYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290042

On Fri, Dec 18, 2026 at 05:14:05PM +0530, Kamal Wadhwa wrote:
> @@ -113,7 +113,6 @@ properties:
>  required:
>    - compatible
>    - reg
> -  - interrupts
>    - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply

Along the same lines as the interrupt pin, could vdd-l1-l2-supply be
made optional in v10 as well?

On the Glymur-based ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA),
LDO1 and LDO2 of the PM8010 are unused and their shared input is tied
to ground, so there is no supply to point vdd-l1-l2-supply at. I'd like
to send patches to A14 DT for the PM8010 that would omit it, and
dtbs_check flags it as a missing required property with the proposed
bindings.

Something like:

--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply

The driver is unaffected: it registers all LDOs regardless, and the
regulator core only resolves the input supply of an LDO when it gets
used. On the A14, the PM8010 probes and registers all its LDOs without
vdd-l1-l2-supply, and both cameras work.

Thanks,
- Loïc
