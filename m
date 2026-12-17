Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500402;
	b=cHs0JdL+zS4fpeENck/eUdjgsc5wlMKCCPkHUeUnKwMeD/IfRF11T0xNfnpquZ3fwoqy
	 AHkrk89NyK8W83oKUPsj9MhSWrj4FOEkxHHKXji72dwECaHD/+ywLYIXjkkO424lVQ6y3
	 ZL52wi2GOd+FGaftoHT9sxtPkXLn+nxILMtSxTMXBtvR7dNy85LV4KOtGagbqf+QbZpXW
	 74RhMFZYNQE0mxpM3ff1H7F7Tb7VO8/HcxDqHZLrBCESmAq4Yu5DjGVNCe9AHzk7Bx2By
	 60zuxgJkYzyxCOru753k/PBEo0yhmgMICh0BvGn3aDfb8ZYriAn/FCZXqv/JDdOgVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nrWXd3PVdWk9YiTHre5ntQg0e5YmekRaXnlQ6KIsMtg=;
	b=gHXs2Ht183T11Q/lGFpItMSGi1gPndi8yXmNCpUMoKYgUz46XTONRmrr4goQ3GtARDPv
	 3xZjkOgmVtU6m3ufpfftnVC643RzzYQeYO3NfrmOtsHhcZ88e7rUVWtO7bp8Eh0cxBrdA
	 u2pQ6i0dxThYCds7jEG5CJoWuDeh756E2sT+QkwjYt9N8q/cdzwPUziEyI1R+WGpAHXWT
	 S4A7dqVCYrnEF8Mk5I99lauignLroJRWlsGFWovyzl1R2wMtIKZAHPwM9V3u1W/6I1Lvc
	 V+kCcktHUddX1Hexz5K0A6njTy+EIcTIND29hijpV3M6j2LvbWgFnaKn7izzvMArsrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o45JDLqj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjvqcwzx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114F0606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o45JDLqj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjvqcwzx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7beQ32773770
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:40:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nrWXd3PVdWk9YiTHre5ntQg0e5YmekRaXnlQ6KIsMtg=; b=o45JDLqjU2jiPUAY
	+6aWoC8kEyuIEseaWLvS9lu3/kVOXNdZc0geTIq/Ut66UoqjtV+lYV/ucCScKiMP
	9sgJvS/dq88tf/TNwFtLF1qJ+b6W+45upaVpuAjszq99N8f1Bqw+zXudU7R76xQo
	6seSPRjS/HONAn9n/rtQtxsvt5GbxW+kOT389wVt3ccVHQhjqCj0+gOWPR5MsqpF
	+9Wd7rg/M219bTmu/b+LRpobaDdDFn9jSxyDKJwxiDJVgcocMdh16gaEWWZbECpF
	vjbMbMBD3KV7Z0AejimqJbNw/aDALyBOEb8JatC8X/ryrGQZ6HqoTnLVHAHqnLo+
	o7o1ng==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygjkn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:40:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso1247941cf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500400; x=1798105200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrWXd3PVdWk9YiTHre5ntQg0e5YmekRaXnlQ6KIsMtg=;
        b=jjvqcwzxTKrmlZDSauvmuKuY3T2h+wi0zPUCLnGTrOONo79Zn/m7SVPYnPGPgsqIhv
         Iyh62VeuL/zawQi+BGC1Zkip6dSzeiPFJFv3KO53NZB7cGPu7KMGtUZw6Jz6GuswtnSZ
         qAeCg9woz4mdQFpZqMYJSwZHCEeoGezEtOUPT4XdixG9YL9bF3YlpxrO7I96HhXBIveb
         QI7qdXKhd5Z71H3D6+PZGz5DqsvSvVb4lVj9uMVyYF+DAMLkTQ997iDrex3OzPIgstWF
         JIy7nXYdbjd1TG3YpLYbcn67tnWrP4gIfzvoRgPljzp7AyvkZdexgYJ8c1OWtqqv68Rp
         OvQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500400; x=1798105200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nrWXd3PVdWk9YiTHre5ntQg0e5YmekRaXnlQ6KIsMtg=;
        b=WVUTw/0tlGH2gngsLtfLwNiwKzFQQ1EH5IY7LrzaVaHMZigVnaAkBCNHe5USqI1lef
         IpG/vtC7LPYSC3QwXJiV1fsGYG1G0P/J4mR79r5KowoVSwYmUXDJ2OJXThtg/VP6FkSC
         iWk/qXo/vsJN43bmBAcpr1QtO0a+DVzmGeicZ/Cw864q117OFkg9z5zbmH1VFu0c3q3j
         L+y0uKeL+8Q8NGcogy9a/+PS4izRq0PS5dpIbKHMP3eBubY35jPr2If37WAqVK0DG8nf
         t6SJcMRZ/iSI768AQwxj+piK6WqXwmA9B5euzS8DyLMZeZPk3EXxS8BVAZsSm91BUf2P
         l0dw==
X-Forwarded-Encrypted: i=1; AL+hErFSQSKAXdCDOQeL5MZ9vIfk5kVB/ZeqXENFG+QbgcQ2i9yME6nmfZxypxe0Nf6iuQtQTPAQd7+R75Mh@vger.kernel.org
X-Gm-Message-State: AB4q+uE38xqzr3coqLvGu6Xc2gS4RClTBIhlMr2pCM79ymSkyT+CCfBV
	HSmOR2IjRa7PS4dj1zG4XI3cnEyVeisqZge1p1EjxIcxVj7P/pdmSLh2rgdDv22Q6SDKEtcF3+Z
	evxjhH9oL8c5EtZNYS+6ZLREOggfCAoauiAluTp6HG/qXkGJ5GQlJpGQojczVf3l0
X-Gm-Gg: AZFdTZdizM10Nug2JfqHNNIJtpLYz1JrCtAmlAark1FQ93tfoAHPMaqnLlEa/D2vQUP
	g5cvk44GuBSvWSc8ErJcMxFMYU2WGSJGpeDvM2lGFawtQP92ALF95fbJ048feerpnjBcHcDEruu
	VUSL2I3S/22+lh0C2rZhphPu0hzgzmtEXagI6O9U8vpe/8vJtUcoX9ex9UFQKfKaYNSgMpYk9v2
	J14697bkwHpQqtRFA6CEszkS9zagXTXlG+oc8kiVTilnlUO5X/Bkp0uI6EP3bXNN/6Wy5BmQN96
	lsZz7C6w53WvwfELI77J1XpTAuOZD0Aisy2s6kFQq9wAR0dV+W2vr4khJ2WHWMXFkktfveWBtPo
	zO5pq+AlR9Oa4AAq1d2kT3VmzDI1NVKrh24dqxW85wLbh77tW2/gh6zxfG4HhsMQFqbe/oNNcSy
	iTA3EkAQ==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr17138471cf.1.1797500400248;
        Thu, 17 Dec 2026 01:40:00 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr17138121cf.1.1797500399710;
        Thu, 17 Dec 2026 01:39:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dc9sm155195566b.74.2026.12.17.01.39.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:39:59 -0800 (PST)
Message-ID: <08ce0933-86f8-428d-8e29-a484f0fc3c65@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:39:56 +0100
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
Subject: Re: [PATCH RESEND v3 5/6] arm64: dts: qcom: sm8250-hdk: Add support
 of QCA6390
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-6-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-6-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23adf1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=tvCCRJzxmQMyQZFMsn4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXxqwfuGdCVHOk
 pgMvDL8OVkJiLV2WH6H7EPR/KABgspJkDTx572/UnC3mIwqRG3G0pNFvLG22r5x164K3cAVZnnl
 4ge32Pf2ltXLEeycxMY0xkVmuELynsA=
X-Proofpoint-ORIG-GUID: gOod6eWScCFlgFLf4QeoW-ooiQBYX6O1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX2Q6/71reg+Lj
 2AIQVS5byLeC6qKWr4muF8Awgkbbs0zZzqR6FIjaBYoDAvCSiO3S0IwkT8DApOLsCzwZ6q+1vT8
 iU5DWE22Pabk1j9A+B2w0BTGe56QX6LFu+Y0SDMbvqcY9sYpTWLE5H3ffOWFKE1GfU6bP7GM7jE
 QqNwg7oiWqFWSREB4jLaNz5j4gc+Ro63uuy6XnzlxaQZ07xMFOqmV+J8F7273wTHFg9YAxWvO66
 lWmKyntT/mYanxgzx/TLFd0PSetalrEa6JFjgVrDAWVCFZMi+2MXgx+d5BJOWeahHMXEXasRS5D
 Hy5aFon0s+0T40hr5Jui+BBE1rnZuDbaZUXDchQNNEJ2WRU5/wkFksRdkSILdVL2uScwInj655m
 KnIZFxBOgJA6fuDggbOo/AT+Jeleq1QaZjeOB/BfGJdSSvk5yEhWxwngiUhxhC8a/q+q6yMhlPL
 7TsBhCl0z01BMm4a2fg==
X-Proofpoint-GUID: gOod6eWScCFlgFLf4QeoW-ooiQBYX6O1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has a built-in QCA6390 WiFi/BT module
> which hasn't been added in the dts file.
> 
> Enable the UART port of BT, add the bluetooth node.
> Add the QCA6390 PMU node.
> Add the wifi node of pcieport0.
> Add the missing regulator node of PM8009 which is used by QCA6390.
> Add the pinctrl of QCA6390 enable pins.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

[...]

> +	qca6390-pmu {
> +		compatible = "qcom,qca6390-pmu";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&qca6390_pins>;

property-n
property-names

in this order, please

[...]


> +	qca6390_pins: qca6390-default-state {
> +		wlan-enable-pins {
> +			pins = "gpio20";
> +			function = "gpio";
> +			drive-strength = <16>;
> +			bias-pull-up;
> +			output-low;

Drop output-low from both, the driver asserts the gpio state

With that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
