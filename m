Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861424;
	b=ZUj3MsomqupeOvS1I7EjphuheXrKMfyKWo9BD57W5kLid6lgNsm6h3kw+t3y9llH3sKn
	 6bz1d8ZO+sztsrM1iuyNjyhcdWhEuOKnjgkyJLxKAjTGfevs701xwqda8lubxHNVaQ6YO
	 JmjqqPYlvoPQN4CcMWGfTbwncSZgA/rjVi9yFhGf1gPybxUrr3baRsac5NuV4rKSYymez
	 dn9jppbr01nuaDIUoUWDou/tGcQ/JkAKOleo6yifeLFatQu07zceLRvon3eHoQDpqNJUa
	 9uy/2HP0r3BJ4Xg8y9ybtSfZnw39Fsp7NPugXTXSJMsmAGTKCAjkllJp4FUANE7D+pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MomQveXWSeZA4yybqxrA8fFahxtdnMC3NZZXSMb/wy0=;
	b=Kp80A0fMz4zv9pJbIUHgyD2FCYk5ew4XJw+n1T7UGGq5wAuRGlCpQR+NKHl7h1z/MYt5
	 wvxH360rfv8Uti/9gmyzMrflI+WG81m0L3G+c1FK3DLQTTxXkhK8FQ4zzqAnsHUilz+2b
	 QdlFDaTuvdEFdxz8aaZFpptKdGh6IksEIZmEz+8aiQJUpI9+/U7qH50QcXdfLG0ryE/k/
	 rqMDyM/SP/JtwOLRCT8q0QSWKj4Lq/fd3jBbuKo8EWMPGp44RrFlXRR4ned+zcaPRMcQ5
	 uEYCrnkPZeqUCiWciVBeH1csNNRtCdFblFpzouYKBUTydREvaNxcJMfl3NqpsxKPeNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkonwams;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KjaAgqfb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2572606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2572606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkonwams;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KjaAgqfb
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVEq33247784
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MomQveXWSeZA4yybqxrA8fFahxtdnMC3NZZXSMb/wy0=; b=pkonwamsZkw8wfPj
	1WeOr2G6pDGDnx9KjuEp2wASmzPI6VZ0RPwlM/lj8nqt4gyOs5/STia8l4khbWEu
	anC/A9FX/xbQCgP14QOEvfUjI0u1E6xWl5h3ubl+Nr9kk/XGVUPUPV579WcxQ/8p
	NBAItOikFUuoryOtOC7hDwdI2rWUqBziuuZfV61bj5pnm4ZYsdwallKD0VOEZ/7I
	vG0z4PBcj7mEtmYUONXyjVjYWAZQhyGz5WV+Yqaq6r1GlUQMBwIL3h+PiRQUJJyS
	P9IWELFRPr5Kza0paSv8U4+s3PR/hNYvVJ+2kWXIxfikWGGGBqjRtoShF7n2Uv9k
	SHLcdg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189evd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:57:03 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f039dba81eso49349e0c.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861422; x=1798466222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MomQveXWSeZA4yybqxrA8fFahxtdnMC3NZZXSMb/wy0=;
        b=KjaAgqfbXwhtQ1D9HBHWt3ZScBSylv1E4BVRsgtVnALvt7zG56gYxhXcsgVkCoy/Bn
         QdJhUjii+ZwF48fbclu22oOyPto/uzguGi6oe/BJi5YUhgNWMKeJA3hRaU0VHetifetf
         FkBKtO56d4Q4OYVEXjMCRRLT0es+sd5qyfgE37oamohTYLNNVjitGRULCVtwOBA6uoW9
         t5qgfLUOnBSM7+vM8twSXdxAx9JcnSJjt+Bv3HgEsgUfBnWwcT90eFp5q8OLPTp3JdPH
         Re+8LuFIUVubEK2VPzMge0u1GyT+mYlKKoJ459Ide2dkpSg2HFiggJ4K8HNkSLkHqux3
         IUPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861422; x=1798466222;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MomQveXWSeZA4yybqxrA8fFahxtdnMC3NZZXSMb/wy0=;
        b=PHB9wd5EThjYLv/HXpPG+weC4P4GrzdgeHmLOS832CQlRZuEfUC8CPcPDOL+/vcECP
         6TZ2xTmtQEHUwpYCfJUbapA1XjT3d3Q/b2aG/XAL5Qh44AqYgbhRgoLulxPwxZihumwQ
         hug4jcdvTH25eNuvOqSpbNYvdu1THusH8FwVZtf/8+O2oBmOVvXQjcRw5oGnZNksBUKq
         lkKs6GURkQS0Vjk0XAPDagq2w04X7IU9jTcwmPm16RrQduDZYSDzzN4pxOBlyefBEgyK
         3VbY+AhhgwnBm/e/rEd8JuoABFNonXiwGqxCXuKY2HFUy90TYx8a4zkCycVBRU980Ktu
         k8Ig==
X-Forwarded-Encrypted: i=1; AL+hErHKFsJyTDCIhH0GVesoqlv1yOLSEERH78JhMBzT/9xWPw//POENr4yu4IVk8BuMNSGp0dHQ4ZzyHdyt@vger.kernel.org
X-Gm-Message-State: AB4q+uGMyBldfAWuAwNDP2kDlE408VGSLHxb9S+eDW0RyjRFu3cdQDzC
	9qCfoccn/uqSTqh6QNrxwl4+P2cFoYN04aLUMUbsc89K5vy89pQMxF/nrwrT5kKtS9TdVmrx8TB
	nZATkX6sUTlw4ZMg1K+mlv6gjvb46REPiQtOo27XFgUGee+3hYx3mKftEZ0wkoLc+
X-Gm-Gg: AZFdTZeUPs8riUW+3nYOJ0+AqPciilW2qFyGBv1a3SXHMQz4rqgc8eXsfBq95fJo/7t
	DQjmCTMsWVDNmD0gey5pJRjXgX6Wq+cp54F4CnrC5MVJKkJe0gyTuTiG7Kyjbj55xU6tU7l0Ktl
	xTbYRefXu+u7RIFozpYmW4GiIvMBiEGUyOiaebE5vzbTFk7E3C8yORZ365fH3oG3ha5CjtUg3tI
	b56Iv7CbYnczNQF90erjofpnr0LjIBHcGI+lrS8tiDY9eJF8tARj27FAMKltG0cI0wNdS6ECwEs
	o9E6j3HiJU/VwJUllklTZ1ABOAuBPfXXRBVOrykoTHY5XNE+tZn1In/Re7k4DmqryiYjp+JWVrD
	h7THZwBRo1ChZgbcguqOEMuQh5FNIbZ+VsFhAbl8E19CxR5er0JjFn4WHO135r9g44mXlPfK7kU
	n9GWfvtw==
X-Received: by 2002:ac5:c92c:0:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d89ace97mr2180792e0c.5.1797861422161;
        Mon, 21 Dec 2026 05:57:02 -0800 (PST)
X-Received: by 2002:ac5:c92c:0:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d89ace97mr2180759e0c.5.1797861421760;
        Mon, 21 Dec 2026 05:57:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm172117666b.84.2026.12.21.05.56.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:57:00 -0800 (PST)
Message-ID: <0ada7810-30a2-4b49-bc28-84c6823b42ad@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:56:58 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Pradeep Pragallapati <pradeep.pragallapati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, nitin.rawat@oss.qualcomm.com
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
 <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
 <d6a52b39-e03c-41c5-af1b-bc252a560b4e@oss.qualcomm.com>
 <f187d525-b1bb-45b9-8e67-f698f193d93a@oss.qualcomm.com>
 <ms5s5dsxhezo45ocukdzt35f3skll5vabujedgq4u2x5wt6465@pw65twmurhgu>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ms5s5dsxhezo45ocukdzt35f3skll5vabujedgq4u2x5wt6465@pw65twmurhgu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: WZjDJlhO6ROsy6fadLkibAhXkpD9egB0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/e0imhdOLjLR
 NvtVK9OA2tdB73bWH5peXDGz2DgGFlYkezItNLoM7lrqh3M5puEecFc4MGTkBPHP+V/ljwYKUxj
 Z2zewSDdVJ3E0QKLxI3KyhxZezMWI7g=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b29302f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=_osyULriQ5Hqjs9vNf0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: WZjDJlhO6ROsy6fadLkibAhXkpD9egB0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXxHVjvzyTImBP
 cxmxbjtcvHGFsbIlXBTppvtQp2PLqcjM6KHi+iikgVH5VqELdasnSPaNqx5YZT/0l2BpSU5Bngp
 Gx+IYhmucFu3cCXjHo31lbf3PJejRiWLiz2i4hQWHJTGvyqA45K3A2F/d9uvJvu4k+BT/vzKHn7
 OTQNs8a1wb/uO799cMhHIzZBTfdMdvI7AJPG3DxB0atkNCYHRtg8H+7Vpc3n3mdJzzfqXn4mQPg
 sisRL47fTOKQqkN7FWh++t26tXe3zMdBqHAddWTK6+8+SGIcBQ/WX73uSlX1XKaTm1ZFEG/gmm+
 LH04BpGvi7/CJ9NvdZPqv/yTU2JsL4PzsOgMKwswiWbRoEHpCoj3bzroHX/2QuRco65IlXqJnBD
 gFALeTDq+GPXRFSnTna1gQaDPSNTOAlRCfJvcpb7lB2Zb3pXa7QIlugVAil93ficdiaRZ7Yv7jC
 2hmw6p2RtfOH2Zvl85g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

On 12/17/26 11:43 AM, Manivannan Sadhasivam wrote:
> On Wed, Dec 16, 2026 at 04:33:16PM +0100, Konrad Dybcio wrote:
>> On 12/3/26 2:55 PM, Pradeep Pragallapati wrote:
>>>
>>>
>>> On 12/2/2026 8:03 PM, Konrad Dybcio wrote:
>>>> On 11/30/26 3:11 PM, Pradeep P V K wrote:
>>>>> Mahua reuses the Glymur UFS configuration without any changes.
>>>>> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
>>>>> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
>>>>> platforms. Also update the UFS PHY handle for the symbol clocks in
>>>>> the GCC node.
>>>>>
>>>>> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
>>>>> ---
>>>>
>>>> [...]
>>>>
>>>>> +&ufs_mem_hc {
>>>>> +	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
>>>>> +
>>>>> +	vcc-supply = <&vreg_l17b0>;
>>>>> +	vcc-max-microamp = <1200000>;
>>>>> +	vccq-supply = <&vreg_l12b0>;
>>>>> +	vccq-max-microamp = <1200000>;
>>>>> +
>>>>> +	status = "okay";
>>>>> +};
>>>>> +
>>>>> +&ufs_mem_phy {
>>>>> +	vdda-phy-supply = <&vreg_l1c1>;
>>>>> +	vdda-pll-supply = <&vreg_l4f1>;
>>>>
>>>> Please move the supply assignments to glymur-cob.dtsi (I think the
>>>> microamp values belong there too)
>>>
>>> Sure, I’ll move the PHY supply assignments to glymur-cob.dtsi.
>>> Regarding the microamp values, are you referring to the host controller? If so, 
>>> moving the microamp entries to glymur-cob.dtsi while retaining the corresponding
>>> supply assignments in glymur-qcb.dtsi wouldn't make the configuration less readable?
>>
>> Hmm, I'm a little torn on this. On one hand these regulators
>> go out to an external (UFS) chip, but on the other hand they
>> are the only ones that can be used for this purpose. I think
>> it's fine if we just put it in glymur-cob then, worst case it
>> remains disabled.
>>
> 
> That wouldn't be appropriate. glymur-cob.dtsi is used by production laptops that
> don't have UFS and these regulators may not be there. I would suggest to keep
> these supplies in the common board DTS.

Sounds reasonable

Konrad
