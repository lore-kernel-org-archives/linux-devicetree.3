Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997215;
	b=01jGZHGzI6cKYJ3r2dX6GxSujWHo8vlToJZrJDx6Vt1izhZnxBm0A5MmrdtpIICmGpCV
	 sKCbethv12ZWUpbPklTaeC1Ymj30RX8YGiO3WRIwDnjt/vpwbexvmH561XBOj/CA8DQ1d
	 6LtngyUFHX73Tv3zrNLnM14ivR09+PN1ZO0k54NyRWudqv3i0LJFZ455sIWnf3YaI9S1g
	 HO/bn70txgQsMGG9LRB5UnNL1SezJ3uk88nEyr/kE05Pee3ycnk9nVpsHNzHKCJiJGJS5
	 Se27UWWDZ87cgfFEMxbt/wrETqGGmWL47d4drt+uHC/u8gARPB/RlNI6crziSe1xg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fGxz7oGFU+a9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=;
	b=Kw1i6QnbPensvxs3SzbhV6dgyftpNkJTiR7/1UNacRLV+Ni96dzLBAvqchoFRd9BGXZy
	 6WHDlkkrVgXLZQ3Vyw/rTP+5WOJnvYtyWGZjQmdzCdG0HnUHucKAb4Z6mE9IICaMxtoLY
	 UgsH63q5NuSWn8R63KVK3sydTo3PNXnBv0qMxDzrye++d8X09dKCOQyNyaQV79uKvKMhe
	 ayD8punaJ1wGcZzoO8Na4VsirJ7T+NfEqwsyp0GdQjbSe+pRF2v4orpw8Xa3tAUaLWeLO
	 AfvfbuNpb03JpfM/kA7T92VsCedhczR1B3nDAxH/zlph7Wt+K6c3ADBta7eSBUpwKgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a69N+IzX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g/0eOfXO";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCD6606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCD6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a69N+IzX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/0eOfXO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCmN3115219
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fGxz7oGFU+a
	9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=; b=a69N+IzXtSJ/CBiMH1a2UKhIDFR
	oO/2TMUw0nxaC7gt5t+Me5RayB34GV5RFy55FKwIDo+TS42OR09mcOZuPIX7YPue
	RQkbBjhnpP9C1zhlsi3jV8mdhMLBNc4fmkiRw2U2H5OMY0SKmUZjN+aLDItOFp+y
	8oHntqwnmhcXsIQGrrGu8S5uC7+onyCcvOuNMfQOK/Hqp+gAj9PB6qILMa87Zoxf
	8OWPsB2PKsLLUclW1uGZhI9i7SDkAo0EPZ9LaLjfnkH41e0XEtodgCeJOY//mPD7
	s0u5Xon/Bpu7SyRzAMrsO5Whx2OGVS8a3d3uO+j7njdKZCBech5svucrIaQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk75u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:53:34 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0329e57eeso9558795ad.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997213; x=1797602013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGxz7oGFU+a9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=;
        b=g/0eOfXOxepa5quvM3z/y8Vd41CXVyd+eZg14qBzNs+PQ8d5PF+7ZMVf+n+gj12E45
         Lq7+Kb5vzm5p98spNoWKIEH6WJftfnNtMGxkVzBrjFrvU1lTDhaDUqKBN0y4zeE+kgaa
         Wn2C0MzYdbhYvA7FgC3m98MaXtlwXTpj/G9uAbt/p7jNzFSIwXk7IfbBRAX2tRbzZtQS
         7EvfSIeQwGb1kU2dR0tW06dJnleUM7Dd0lP+Z8RvV6RCBCINep/nhrViglVP1CJSg/HE
         XXdVWlpCvKTj7Gmr0BrzgOjSZhfwijE54jIWrMNSG20Em4TLoTUrzOW07Hl6jxT57UcH
         wCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997213; x=1797602013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGxz7oGFU+a9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=;
        b=skhpXpNPOfyg+Xf5/APXHE50xzjiTyc5xWQOAwWURaa3ZujHs2duIkvaLoBQCptaT3
         thfqJ3SRvwWjW2ktuM9r/Wb0k6knBnBys335jY2tnXnRaxxRj5qAIZrScLQY+xF+6s3o
         V/Hlzw+2o5sEub5U2GsKEg2LXA/hbuYqWvW8WFWk10Sz0/A05jNjnE7iE225gwjHejgP
         P0tgT1eKFyzbXz+hylUZokLoUFyhRHWWfkBGybScjieATYgnVaIFBE+hHgHuKKqijWgx
         pVtv90lWYJo4D4h5+s3kmEzOCUIo+DN6uxQv27ToWbCF3GVTUfb/LVo5IWQAgP8OMlQl
         k2pw==
X-Forwarded-Encrypted: i=1; AL+hErHDCeZR+gPaevKvmcMRPL4jkUuobw13r5mJauWdCO02cAwzy9DHW/UBxCzCqYW74eYzysl/Sbx6UevN@vger.kernel.org
X-Gm-Message-State: AB4q+uEcNXv8wsdwIgPPAdJWnc8IBjlZqrUHbEkQdNomdLOQxBo8zROI
	5KLj2Vp7hGeHeqdkYCCPE1ZZX+vI0/SffUIp58TBOHutwcOEMS8stKtP1dL2tIZmvdQ2c3I1NvA
	+kiWK/1+i32l8x6IZbbvdY3uUh4hNg4Glt17iLwBcaMt2qxfGH1XSaMpdzjUUF04n
X-Gm-Gg: AZFdTZeDwraimY9tQ/hHtPUpxy5MjHCC8IJ+u5QpYiLMabEH6lp2dO6CB9rFqmF6tXg
	HafgKHhEY3GYy3wegC8kbX0MgcEUmYNIcnedrTRF9vNMRkavWVYLmY+JfC7D7a735+EKnhI+gCy
	xtaewyRpSZuBUwh4QLhNor2aREoDiVnWv6NHHGgXdIhv9U7BAVqIh+l6aUHY7806daXhbr9DCf1
	Ops4dYurBWMs4O2Q5C8mQ5U8I8rDOmJq3/eRiFmHxLkc0zaZX9/WnsKsSNiexao+k1anpgKVbKK
	Wwlm+/XwpsUpcaTcA+yRPqRSBSL6c1lYo8O4NwDP/8T2m+9MjhpOwAzj1BXZCW8CHJYS6DHzReK
	pK/zUYQ4yV2CA0FM2TXSzdChFipKSi2mwCztiyVLJiApITXNtXaPhU5pnoHaa37Zt7cM5ohhbG4
	kk2DJGwkL/AZFXR5VBoVgrJ72PCq64XWKkSNieeBWa+VSFJMvvbBOiyQBu
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f47bc508f2mr28597955ad.27.1796997213131;
        Fri, 11 Dec 2026 05:53:33 -0800 (PST)
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f47bc508f2mr28597715ad.27.1796997212642;
        Fri, 11 Dec 2026 05:53:32 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm19105825ad.54.2026.12.11.05.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:53:32 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca SA8787P
Date: Fri, 11 Dec 2026 19:23:21 +0530
Message-ID: <20261211135321.1183878-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-rich-objective-grasshopper-f0cc9c@quoll>
References: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com> <20261210-rich-objective-grasshopper-f0cc9c@quoll>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXxPoUe7Ub1iqK
 37hRJ1gcgmzuLYYqH939bDPu+jF4vatrsuWQ0CsWTT08JGycdINFXN0CNo2Ylf0dyrFAAeP9w6W
 WM/LbGpi8W0GWDjszsrLwBtA7j/fatjzSScXhEz61c63weqv5MwGp1HIcWpICbONQbGyDRwou5E
 z6P/HYOwQvh4g55DukYZen6bG+jZ04NvsRAnBSVoHnVCUhqj1WRybdBMcVWPpK0seA+SksSepok
 S7owhazyWE1xcxmMK9qcDrWuEp2OZxAR1YaUNO25AMJz/Fpy9BFM5k6uvCHXUcIOX2TJND6h/En
 26ejpJC8RcXv/xwj16vmjBff1Ny64omVMKP0cxQMkNAtvAehY7qCrLaxN53FgabMmEbRZ4yEph6
 fKfzdz6mWtBKG+Y39CVcKxGMERLp2H6HTYPUkLwd1CzfqBoRT9KSI317ffGbamSCL0gZ2JlgoCH
 Sl8lQCnDNuvMbHX8J5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX2wiSdu3y9V+q
 NL6ChZltmhPSO73W70aL0zlnh7M0F4FVZ6TXbidXq2OjJmgjYGdS6K/QsEdQ31hW7bnHhNE4dVZ
 imO0ikUZ0fD4FFiADMNE7A1vk2xtDiI=
X-Proofpoint-ORIG-GUID: GovScP4d8ZoX3xHCKMFG8CAnxHVi6t17
X-Proofpoint-GUID: GovScP4d8ZoX3xHCKMFG8CAnxHVi6t17
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c005e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZznxuazA9NXHp0D1A7sA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On Thu, Dec 10, 2026 at 09:27:33AM +0100, Krzysztof Kozlowski wrote:
> You should have retract all the v1 patches you sent. You also ignored
> message from Mark :/

Sorry about that. I missed Mark's mail that v1 was already applied and
sent v3 as a full patch instead of an incremental one. Please ignore
this v3. The follow-up against spi.git for-7.5, with a Fixes: tag, is
here:
https://lore.kernel.org/r/73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com

I'm also replying on each v1 posting that was replaced by a later
version, so it can be dropped.

Yadu
