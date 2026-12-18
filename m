Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600062;
	b=QS0EFm2zdM6JsinPyxbyt6TZnNHUrq4N1PMQB738wV85pqNaVi0s8Mp1GtklXK1yXmEi
	 2e9MvGPASQ6OJ/NfjmAILjhdM632ajp0r3Dbfw9XJ56epbaWTeacKa3N/WPZuhv07NcYR
	 CFYqdCbo9MeML0hsLuZ76l1I+nUJfCVBo99spvYzklOuwIr4LDqHorc/CoL+v54vmXxYq
	 y/eD4HO1qWmnjc3TtzWnBvA0Ndr5c+Ry9zDgwiFUiH9eCRB22tUvojqcnlbSit10xpa0v
	 TrZwbNq5yUM8967joijyFKQql90K+AxrOUn5JfoBkUCsC1ONJmvp2dCnBby9RmnZzdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
	b=EQZPhuRor3r8FOtKSxtWFQfPB9Yn/lPDe3RPFT2hvDmp8XYTsUwWN2wqvXnKzdoqQw01
	 SePrhVs0oo9tX+TymoByHON/8FF3T8neHipqO/QtWXixgl9ylutwL3S8K7Y8I3MHtKn7s
	 NJ22gFHtP1+ib8oCavbp1Xg68ToZj8j+sFBk1nef7n2aInWe4rNt+quicWbb/fnWHpYcR
	 Dvk3AFps36oueEXLi34rp32Vq0z33inE8vfUVTqogYj3iay7o5fDYFVZRRps/bfysnnin
	 vQ7TSldgKSaRLvefLxDjnIR7TdiQGWTGO9zN9avHRblHqIbwNdsdj//AuEvkG4qI+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ED3606A33A
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4ED3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICx8LL3972248
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang2g2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:21:00 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so93623e0c.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=cARHhT+xblkLHG0slkR+eSkHnHbVND84n7WcLBo+Jcte7GJiCBupmxXek92kYVPCx8
         96/K6T53Y5nxtrNFkfIsPHW/KnX7vGi1f/hrjH6Suo47Wlyt4t5XRf0wrNISEZIDc4SZ
         xwTuUSJoB0bipoBD3gvQHH+F0+v/yAKQfFsVclsRQFyz1yAjJWyop7XNFKHqlel+1qh+
         IcnN89kO0SBbHSMA4EpYdzInCZbnOOa+vxReskLV590J8jTASNOwh599snMW8usLYO+q
         CcKUIu73iJl4O5a1qZlDxUkMGeYlzcVQDedH9Hq0KDFHXZn0rtPjlgqdhFb0lQ+f79L8
         1/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=uIfHapX6S92GqYF9IgavXo8JBIKgNE5neJwq4jqcPMjnaELGGFFqNOPPi05HccvTRF
         Kfh+Y8kM+nN3A03Lwi6roGyFYlL9vt29TUM2mbNufVRU5bpScmxqIME/Xfwlb/0+tcsm
         GDb9bgSFP45tX3JFqZJBHmIgayIoW49AM0P2g+zP4plwa0ZoiYR1Jfaxu+ij2d8bUdKe
         D0nI/eoyoHtoyDLtbpo4d7Z36vl8bQTtk8PGwxboi6YLS83qKi2zsSmObFhM2+326S5W
         HZX5cAq2olCl23yx4wFmyNPUl3/pRTfFdIL8r2SWVLPFccY9eIfWbEwA3HCEUJqaq098
         dNhw==
X-Forwarded-Encrypted: i=1; AL+hErGI8TuCp6eWDhLyRjxkIt/WVDCD+Tw30XWuz/MdLKEpHQFJlxPcm1aEA6cp6vAcatA/z4N4WIiovH2S@vger.kernel.org
X-Gm-Message-State: AB4q+uF9iNZOmlcOnvU/fOGbOqdWSMExCklbK4VpHF+NQJiF7hGRAXcx
	mSdXEr8W/t1QeqzupxmzVXG1NuSb6w/73uYuNKzyWJSzyU4k7K7EOzKd2moSOZwexJu1nStn/g6
	M+8DdAPlgr5MXnqEoSnO5kX3618FerC5Rcc+d04CAlXObeXq5PVZiCvNnRtD5rfE6
X-Gm-Gg: AZFdTZf8s/O/tFcM+5vczlL9gZ9hkAdcjEPMxDSfmHZTmydz9guhmyv8TVrRrmD1qGH
	2UmzpmgC9K5myDE3ighGWAevjuSK5Xh3LTnWH2AY/bOwBHdX5cswI3QmxgSYPGTW+kw97tBGnOw
	VxnRp5DS32OLMuHqW3gPgXKAeLuIZ9tbLIjxsmjiyDPsxXymoyxpwT94yg0p+8PSaPwnTlSs9Ed
	YFaBsNGIF07XPsTIdQqnoyi/PGAAlybIa/WSugU6HcoWX6idiMo5wmeoFk6sm23HofQFZitRUBX
	ael8yYxwMbiEo8ndXOv5lWkZ/fk4eL/EEuOUREW0F8lxav7XyRzMoIOXDhobKFN9VGCftUTq6GU
	61SAFMFTzy6+ZDXY4hFeAXdsX25YzrkNvWg0SVANGUQ+xbZqRSD6YXNhI/sxTR5sIsg1wi65W8t
	CWklYJlw==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786894e0c.5.1797600060230;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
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
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25333c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX+c75BM7JbCI2
 Hx/nXJsrPhT2vFRd3l8tK3uenQ05xgzkq29ezAumPYVT08/CGNjPerrFEhQ4cja2KniKPlVqnTB
 tI639onCv8UFQRePS/B3ZZHsPkEuQEAZfkupT1f4y+KED8U+mzoUpMVqykwqdNdh2ddhJQw8SxO
 rDzZFcxaPbZbVuz/bzZSAmjHH3O5Ja7kDetZShAXdDPuWsYDQRz2vmYwc7CbgRWu3dkqj/M2y4t
 qgRW2fKoWL2AChSrYV+nAv+TZOqkRewfnIZnA180HCkzvXx5gwPC8BhgUkADZ5c40aIj3bxuyO/
 7rzzfDFOpmKoyGImtDE7Slde6rqU64DVWod2QlJ1xzysNNi1P5aAMjq6GEh9ORWv+a0qDRHZiwq
 ZKNnkHIxkjEkToFLIt/T7sDRpMPZseJjX4yQZuvY3nl6DWNS8PlFOrxuDOeH8pJ+Y+5I7zIGrO6
 QIdKOvEJpRWuQd0FY8g==
X-Proofpoint-ORIG-GUID: LAt6jliUPZXxef7IkU_X56zgveeheJXD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX0ok18pTo56QQ
 BmO+f/ynycayiT6vgtp6th9xp9J7WPiVPN3SHLnsYLnS48wGPc6fGbF2IpNH3Fpv7rzTjOYgGAc
 lrJkMD/TnyC7PYi0dd80Q2plhwIKzz4=
X-Proofpoint-GUID: LAt6jliUPZXxef7IkU_X56zgveeheJXD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
