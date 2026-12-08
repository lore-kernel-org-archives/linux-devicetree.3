Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727868;
	b=DeNIkbiarHwLXjdXm9nwpdGa1AqY+aN+wvgD+b14Z5AMQ7EMoWygb1GJlkpwVmKKFESz
	 OCSiQ0abVnCBb1sWB11a98KEKWvnBUKAM/CcErFz7++cL4lTxNtwawSEPi+ClmPL2wtq4
	 +zVCHEZzNNQ+i8nIDdHuss23EeixiGa48N3SVXgvU8pPhvV3Z8I49v2HNXuyTFuysr8A3
	 JueqzML+/1hYE/LkpRjZgnKzAFLbj7/XUwq/T9jMHDUqyNsCDBBIYlfomxsoNDo8vBiwQ
	 GNu6YshCPL+MljA0HCqdFTpmUe2kfPTWCeB/7I+SGP5U3+ih1UCbLMeFE6xujLdmRSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ij2Un8zbar2eCykPXjaqm3ueUOLbGZ1AdSGZbWW6awE=;
	b=tvHweJnnB0sQr11dpacLMufCh36RAlo35Oqfk4PEHUAUi5IUYX6G/5ujhW7MktS/Iun0
	 KmOpfm1b8eemjahaBA7oAuO9PLYGKobbA15CW2VQxAyaNE2EAsCrL0NlheNk0szk32vhD
	 625zEWiHO1li7gybhKJJcS3VwuW6eerS/s7MFcJsOM6yS7HOHyGmFksvQv76MI9iQojdw
	 Xb6Gr/KmrxUR4eglBd4LDo5goRqJFALfBSBqQcJ68s6C3K213yOsfeI9EXOVN/J8HmogI
	 OV7sVk7a9Z8yMCFCSZvHDb14xGl3bSiD0sM2/QEq1MUZPwoBvFL8oQtVuKGNTppXk/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Xm3/TwHV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqrPtHKT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916A4606A334
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916A4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm3/TwHV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqrPtHKT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AUG3H1189726
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:04:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Ij2Un8zbar2eCykPXjaqm3ue
	UOLbGZ1AdSGZbWW6awE=; b=Xm3/TwHVtYdDER99Ge6X6Y51WwVmCanY3T+6UMdY
	I9UWJy44HKMKbkN0LyEMMzndM2mvLbEKKvI67CL46PIMlR9E0z0gw3Qm3zuUr+QX
	Eggo5B0BKvzYy3Z0s7C2/a4jZkA8DJvB4xArqxYmxDpmaUi3Zxuj8jpZ5cKKguOr
	BYBaGvhW/5BQI4JyLCJ51qZkawsukKXONVOZsXUCcfjYmmB7J9Cy3/IJ5YBbAw0W
	5kVS/6Dy4gzPZG2ZCrgX5tLO39bmzSTZ9oAXVQ/HO0ciRJ8pUGeo5eDFItJT2/aF
	C3aAch2ZRScpKKnlVb0N4Ld1Xr9waUVx2Z4TYfJEqsa7OQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea9982-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:04:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso144098985a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727865; x=1797332665; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ij2Un8zbar2eCykPXjaqm3ueUOLbGZ1AdSGZbWW6awE=;
        b=iqrPtHKTjt6URlmMg7nU+DSUWjCwE0VGSQg2N9ecuMCf5TPEj+sEqkwZ++Ags3qb/Q
         l8n7nA3D0jWjFtpIPazumqsqP7GgsRdUakDQg8BvZtOOcd8w5DHba8NO6b34Dr0pKBOx
         YNIorPU0DgGp1bOidyXdZ6jSerXpGby/5SpVVamlLqghg4lpYxGP8QxHs3OfBFUqKaot
         mIprKVd8KMiNPT7hdk+I4oWlpQT1ARzACTEewHGwZ2AQ0UFE8RnHpUyyzNh2fQ4IezhB
         UglT8i+VEWp4vstLPwsw1yEC3/gDteexB4YOokJCPhXbiZiuHj5Hl1f5NIq/nFU37yRm
         L9RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727865; x=1797332665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ij2Un8zbar2eCykPXjaqm3ueUOLbGZ1AdSGZbWW6awE=;
        b=0DULG5Q+JHb03JG+b8IcqtbNQaYvjQJEfquH6QJNzoAPqE4LURBbj3R+e2qD1y9eyn
         TFoh4yuPtq2xrF7+WuPnjAlzNOSvhYvMgkLjev4RwcGBWUjX4cf0UNuymIn+lGgAby4D
         gP06YpSDtaIp+Ks/4IhRlb1qQZxeK8xwhpql4XiIwFnCTu6Tec8R+mYUEueSIokhXHQx
         0+DTcNDICW4ZkSh/mxXB1dERocI6hdNan7YPfDgOq4TzXcoTaNu9k2J9LXqt+Tdcb9t6
         9PxqcUlQeb5uRblXZa8KUfGx/2gR3op9HHJFfqwgq8MVpi/IOlm+tLuahZIXTtm6b54l
         ye+g==
X-Forwarded-Encrypted: i=1; AL+hErG+obS1Fim5B2P9kyGItCrSRANRL+V5mB4G42sCIyW0Gt8hWTB8UvexeYx9g2VIUapb2STHvIuZ41Oq@vger.kernel.org
X-Gm-Message-State: APuU4Z/WyKQfHRU5SBlYu+tNDNDQ19rajj/OMon3zE7HTlHES1noeW8f
	V6iBN0dP/vTurbUiyoYkXZuXclrrIcdmKeh5yMisagEFKcGHRfouXIfYToZCtUN2A6nzAc5rQtR
	Mhs+FU8An+N3JMme6JUeb9sB3cKZNE2498D9qf1jV6xztrCW1yXlQ8d4QUPexKEop
X-Gm-Gg: AZFdTZcZx3IHb3v0bd72/u4Ihq9mPGCPcuqakpNZnt+q8VRzv8nCJ5gLxkkWdw8r2/+
	j549k537tb2hXYJS6JGqk40BDqdr4c3oygiZSM3p7sfGKHGAi5l6NypCTGuwA/YmAiWGoKJewOm
	RSbfuD+4yJwMm0/+PNx4Djcf3QDSMGNDp4xZMdEmziyXhGWRvTficT3peyDTGoR8ilkzlBiuK8m
	4iABeruC4agit+Nw5Tk2yLXJb2XhTu3cbllLO8Bouv1c3PsjCM8koOmbqcBmCUP3bXHMY8xni11
	8IGJIwVl29UKVWuHX7Dpee+yuXhVO//KRUb8LBtOjN8CMq77SKBSNuhBHmfcusc0doq6XhqY93a
	Ohj2SiZFcQXWgn94nYygbpxj0QDu50BEs5Y0PDCHTOORyljypyvuHeh8gaDao1w==
X-Received: by 2002:a05:620a:448c:b0:93f:4a02:ed99 with SMTP id af79cd13be357-94ab45d88a8mr356219485a.20.1796727864715;
        Tue, 08 Dec 2026 03:04:24 -0800 (PST)
X-Received: by 2002:a05:620a:448c:b0:93f:4a02:ed99 with SMTP id af79cd13be357-94ab45d88a8mr356216285a.20.1796727864095;
        Tue, 08 Dec 2026 03:04:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bc9b05sm71764995e9.7.2026.12.08.03.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:04:23 -0800 (PST)
Date: Tue, 8 Dec 2026 13:04:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] arm64: dts: qcom: sm8750: Add CoreSight nodes for
 APSS debug block
Message-ID: <sznxqzsnugeqmj4u677mwg7lh7qbl6uxqaijwuihcmu6eaoixe@z7kkhmomayjb>
References: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com>
 <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-2-0037736dfbc1@qti.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-2-0037736dfbc1@qti.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX/B6otWeBXWHp
 i/kuDtB/eI3oWd+VGFR4NyYq0Nc2647xCNbiRWZf1M7v3J9uZzX0pJFCSKYZ8uyFKby46i2u8zR
 G20UKCb4NPoUzuEToJm/IQXXo2jPv28VN82pkgrUovoNhOETdDTMa+Ju+vMcx5+Ty9BBWomG/dq
 BPnePTZ/dYQxiHVPxo0uzoimvdUYHMLtRqMRbiXSTrn+Z9Gr6XL/sZ361oTUV5jwC0tq6uTLdRh
 mLgQvGzSzp5V+PKCYnjkWB0gl4GGNnAM5sp/EkAf9iocxODl2PqZfCQKiketPjl+sdUD1+4KJEY
 Wh1hIBoSol6FNu7NgTIiEdFZUguzokR6aL6Q6hbOi0iB1ImI5S08rRLUqOK38OBL3TTM6P3vmSq
 abNHo99LoTuvpEMFc1cxcDph03/G+UMk6KxVIzoiuIT7kYUmtGnb3TMlL+PCVjxfiU8cg7ovLaV
 kr6nxx0Fk5psqCIje+g==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e43a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=gMjD2BWY9IqokjSQDS8A:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfXxMqarAXlsv3D
 fnrlNKBTpsh7lKk7zMnorqEV/SJwR5wp1UE+qmYat+oyRqtEHuW68Hl+sCli5le9douMpEBVttn
 8sj97jJ6HY5w+Wx7BSwQl5G64acYU5s=
X-Proofpoint-ORIG-GUID: 4bY8r5ioUbSrgtAcXa6yWpQMnH1_81Yo
X-Proofpoint-GUID: 4bY8r5ioUbSrgtAcXa6yWpQMnH1_81Yo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

On 26-11-27 12:37:35, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster0_pd/cluster1_pd domain to each of these nodes, so their power
> state is tied to the CPU cluster domain and the runtime PM core can
> power the domain on before the devices are accessed and let it be
> powered off otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
