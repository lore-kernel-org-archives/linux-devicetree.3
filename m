Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998046;
	b=oH/TlYym3w2ZDKSCV76Xajny7O+yeu+J6FZPnSaOzqY0aFtDT3lV2LcGLsMveGx34PWb
	 X1rEMCnSbLz7fRvM96ou4bP4jkjr8KfJSS+kNJE0V8JtuBfzTOTnbEvRdVfY3yZM9fnl1
	 2QVRxR1WQynAZrDykpZzqUGTeGBoaYfsHkrJRtEomWEfe6KG1jTCF18oDuDun9owbc0+s
	 frE7lCl9YMCUWfhOQK8PvqqWz/t0JO5zZSSLngepswZzHTIvVUTb96AVn3ovLMUTzpDMr
	 ZJFkJ6ckFiKoJrnQ2E7pXBR/wZaUbhfA1uLykrs6rwz1c4ieKI+ShMs9X/98ly/HLWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
	b=jX3HHkZoVvcaS41SDXokRaJXkkZG06XWglMBwtqYopNnw24pPvJMISnk4Xl65dZlOvS6
	 6mNTzT0Kmn6IcLFVP9jtBozTJuCSlJzbGlmlNK0P02iOM9+0CyKekdQ+zBw2VOi7Yvtyy
	 S+K0cbcXQr+0+krPIrMPcgH1YZDeVv/u4N32QjUyXvtjVQuhUhfBWxkXofs8MjfD3LTrE
	 iGfeE9LnWMNQtvnhmzv8pcNwh6V3z1LudqN1ZobNhbnfpQGqMqB6f1VhSIVSNtj3si4dI
	 eNsgoiWiTvaCDFPptNOVZezVzZKOZq2qRSu/xwF/JwPGCzae2HnZwYBH3Ce7/lxTVng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358F2606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p8rh1473736
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=; b=dn5wora16WVj82JR
	+Rsi1qOos0c/2ZkULCo436uRfhS+wFohQs8zVO50X7d0FRKCB7q5mH30zlHzBHpH
	IHWh3kZbVzlnarc2CfCIUUZLlcUJH0W44fLgpqYx/dgWni6Qi64cKD4tom45TWav
	2Qj6ERFdHeC2/AmSmesNnWb4zuC9ClEW1S+nr+lQfyFtitxTRLy7aliR3VVf93zH
	4PZCqNDwTnqaFuOqZ0dMX0z+nM2wG07q8n3TzLHpyxULWwIUH9jBWKf8FqsWesvw
	GpadnuLI2z9GpueMM50ExhQNTovIgeCSLk5aFepCutILJuj7ALhh9qg2Z6iVTMdE
	1mR/RQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1hr5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so12301e0c.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998044; x=1797602844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=CkpGNGAmId3Ohb0h/DDhOiulzJxNtOIkQLCeh0Up0UcE3uIwNSX2ikIS1mfCVYnyjO
         ipZYgVJbEhqXM91+EdhUx4MYQ8vmHgQr8zbZ2SGwqcauD9hUunF24SDyEmTQzLA+Kw0L
         c0NrDN4CG1r0ZNZVKDa/O5OYrybPECOIhunHciuh2W4T72uUSvC8l8UdRRmzrXPL/+F/
         VtY/Sn9zyZze6of8Z/wW8CqeaWIzpxPt0gcRX+6A0ESaN7uiGASO8rjEHq/ElK7UT2I/
         dFjKcuCJ9BSUtVsvX8LDi8/tLC+6Q7ovlN7q3/HW9Nr7CUZN8fJnwJQ1K7/Oo56pg3OO
         S36g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998044; x=1797602844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=SS4CoiZ6IsRpclwrqn4NijtAU9nJ4QRLfy4n0cGB61piOK5qMgwJ+CXdMD3FhuG1Dz
         JAfT2ddjq8/CIwyKUD4l+orj4eIV6lfo/cWNX1V+Ll1fGTjAEYXMRNmXySByv7l4c/+X
         Rh5TFY1QzZPv1s19PINGCo2hHhK1u7BqbLhKeKbrry55Fd+TsZPdXzUumAUfBPXKAQ+W
         xQJAnL4O+zFk/rov8n12nhU57uGgQF531p8ssDPiIC9fggegf1q3rV4HsV1bftrHht4T
         C5xm+NkhI281F0yLQXDQIfYPzVK6rtSl3gs2aTS8Gg0pyU0f5esou6vNNUYSkgmze+tK
         6sQg==
X-Gm-Message-State: AB4q+uEUQlYptf7qqpvwRhRJoyNxj3wqXOdbN5dkBbwfBwVfOT0rRMyB
	AMx3IBAFAqCHwyS4+bewCMysjIENW6GuD2N5AGNemD1sJxoGb/qjG2dKultcXsobDhlT7OAuTtf
	Bmy6I5dMXOxpVKiJzKOM5A01x3qSG3RNf/PPy3MaM01U5W8hm+0LeTv9p1I1JT0ek
X-Gm-Gg: AZFdTZe85IjNnij8quIpNBl4yd0CjzVBLpjo4GoIIZethVRSAKDZRa8U7Zicn7QFcgD
	INnfL2bzWbGe77WqAk0TnSkxqvbqydBdCoSk9HlpTj/fAwI4mHPfu6Qm0eyk0prOyAxyXXxdGcY
	aZly4mttZc4jjH8CXz/jtOcAdYL2+WMWzfsVxgBwRWyGeG1A1FJz+ZX07o0ph2nnEF0vpEHtfob
	1etlmUqmbUqZn4ulzyNbAj3wEN8XvYCDP0eb29rmk4iDq9XIuOSVx1VIy8ZTLhi/XfFLgaBIaEs
	UIMTBVQDiwI8DC58Ci4layuzdQaT6tx0YumXgo1pwFzXcSRhYLJllbVSidMoRRJb7Y4RT/6+H/a
	sTXj5mpwfBYURQt3+BxazhGpCn+0zjpd/tl+etet02vIHEv2inyQT8g91tSWa8xFMnpKBf0Q=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769348e0c.5.1796998044122;
        Fri, 11 Dec 2026 06:07:24 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769244e0c.5.1796998043418;
        Fri, 11 Dec 2026 06:07:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0994fd1sm82099766b.35.2026.12.11.06.07.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:22 -0800 (PST)
Message-ID: <e7abd6fe-ca49-41e6-9762-085ec9fb38e9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:20 +0100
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
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0DhmefTETIXl
 hfgQ3C/qCz6JPwlgjXeYdDG7oBGpgUkNfTdNwCc+xmXdgdXs6IjHxUc1KTYHZYaSwICOPwHHgpA
 /zWW2VvnxPaj/YKgcbml9HKIz3GV5Yk=
X-Proofpoint-ORIG-GUID: 2P_sgETf318Z7QaFaIt2pv2iPr6FgfO5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXzZZEqnrMKeMK
 w/TVso8M6ZOR5m+CumxVwLLqAQHHDMAydubRXplxtG05opvt17VcWTkbYMi9eIxK8TUa3SqH8BA
 UGy24VPVdsgF2BqGZI/IJ/wBWjlv4mOmZXXCOMbQWYucJISuxRNjQCpWitOGHGq7cmi3uY3t/Is
 sqSR3Z0/ovAz2LZNFxAuIioMW7z3poTDo5ieijgfMSq8AdOcQDfZ4IKGENsLYxGwbmYKUPUqVeG
 kV/rkvGypdGZDl/6eLRXrGqJn1pdiesMPogqprFWllORhlfHu+RJerN+tra1g5jcIz7a9ETq9MO
 S0PRUo+e+vBTzdNlXZ0DlM/gS9ppK1jCtq+mK1I1OhDGc02kJqHzY5ki3aZM5AjXb4fL10FRLd+
 Nernl1sDbUZ9DHq/iNMaWnmM0KAv70SIcpP/nSYt/oY4j2ZmJI/ihdTeMq5SlxMsM/ovX+5jC1a
 3a4Qcnei3PkFTp5lajw==
X-Proofpoint-GUID: 2P_sgETf318Z7QaFaIt2pv2iPr6FgfO5
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c039d cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

> @@ -639,6 +700,14 @@ &sdhc_2 {
>  &tlmm {
>  	gpio-reserved-ranges = <40 4>, <52 4>;
>  
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +		output-low;

Drop output-low from both, the PMU driver is here to take care of
the GPIO state

Konrad
